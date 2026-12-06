// Downloads the prebuilt hipmmcode binary for this platform on npm install.
// Uses Node's built-in fetch (Node 18+) — no curl/wget dependency, so it
// works in slim containers and minimal servers. `tar` is used to unpack and is
// available out of the box on macOS, Linux, and Windows 10+ (bsdtar).
//
// Download order (same as install.sh / install.ps1):
//   1. The official download server: latest/latest.json gives the version,
//      then v<version>/SHA256SUMS and v<version>/hipmmcode-<label>.tar.gz.
//      The archive must match its SHA256SUMS entry.
//   2. If any step fails, GitHub releases/latest (checked against GitHub's
//      SHA256SUMS when it is available).
// HIPMMCODE_MIRROR (or HIPMMCODE_UPDATE_MIRROR) overrides the server's base
// URL; set it empty, "off", "0" or "none" to go straight to GitHub. A custom
// HIPMMCODE_REPO without a mirror also goes straight to GitHub.
const { execFileSync } = require("child_process");
const crypto = require("crypto");
const fs = require("fs");
const path = require("path");

const DEFAULT_MIRROR = "https://www.hipmmai.com/hipmmcode/releases";
const REPO = process.env.HIPMMCODE_REPO || "HiPMMAI/hipmmcode";
const isWindows = process.platform === "win32";
const BIN_NAME = isWindows ? "hipmmcode.exe" : "hipmmcode";

function label() {
  if (process.platform === "darwin") return "darwin-universal";
  if (process.platform === "linux")
    return process.arch === "arm64" ? "linux-arm64" : "linux-x64";
  if (isWindows) return "windows-x64";
  console.error(`hipmmcode: unsupported platform ${process.platform}`);
  process.exit(1);
}

function mirrorBase() {
  let value;
  if ("HIPMMCODE_MIRROR" in process.env) value = process.env.HIPMMCODE_MIRROR;
  else if ("HIPMMCODE_UPDATE_MIRROR" in process.env) value = process.env.HIPMMCODE_UPDATE_MIRROR;
  else if (process.env.HIPMMCODE_REPO) return null;
  else value = DEFAULT_MIRROR;
  value = (value || "").trim();
  if (!value || ["off", "0", "none"].includes(value.toLowerCase())) return null;
  return value.replace(/\/+$/, "");
}

// Small text files (latest.json, SHA256SUMS): the whole request within `ms`.
async function fetchText(url, ms) {
  const res = await fetch(url, { redirect: "follow", signal: AbortSignal.timeout(ms) });
  if (!res.ok) throw new Error(`HTTP ${res.status} for ${url}`);
  return res.text();
}

// The archive: give up when no data arrives for `stallMs`.
async function fetchBinary(url, stallMs) {
  const ctrl = new AbortController();
  let timer = setTimeout(() => ctrl.abort(), stallMs);
  try {
    const res = await fetch(url, { redirect: "follow", signal: ctrl.signal });
    if (!res.ok) throw new Error(`HTTP ${res.status} for ${url}`);
    const chunks = [];
    for await (const chunk of res.body) {
      chunks.push(Buffer.from(chunk));
      clearTimeout(timer);
      timer = setTimeout(() => ctrl.abort(), stallMs);
    }
    return Buffer.concat(chunks);
  } finally {
    clearTimeout(timer);
  }
}

function sumFor(sums, file) {
  for (const line of sums.split(/\r?\n/)) {
    const m = line.trim().match(/^([0-9a-fA-F]{64})\s+\*?(.+)$/);
    if (m && m[2].trim() === file) return m[1].toLowerCase();
  }
  return null;
}

function sha256(buf) {
  return crypto.createHash("sha256").update(buf).digest("hex");
}

async function fromMirror(base, file) {
  const latest = JSON.parse(await fetchText(`${base}/latest/latest.json`, 5000));
  const tag = String(latest.tag || (latest.version ? `v${latest.version}` : ""));
  if (!/^v\d+\.\d+\.\d+$/.test(tag)) throw new Error(`unexpected tag in latest.json: ${tag || "(none)"}`);
  const sums = await fetchText(`${base}/${tag}/${latest.sums || "SHA256SUMS"}`, 5000);
  const want = sumFor(sums, file);
  if (!want) throw new Error(`${file} is not listed in SHA256SUMS`);
  const url = `${base}/${tag}/${file}`;
  console.log(`hipmmcode: downloading ${url}`);
  const buf = await fetchBinary(url, 20000);
  if (sha256(buf) !== want) throw new Error("checksum mismatch");
  return buf;
}

async function fromGitHub(file) {
  const url = `https://github.com/${REPO}/releases/latest/download/${file}`;
  console.log(`hipmmcode: downloading ${url}`);
  const buf = await fetchBinary(url, 20000);
  let want = null;
  try {
    want = sumFor(await fetchText(`https://github.com/${REPO}/releases/latest/download/SHA256SUMS`, 15000), file);
  } catch (_) {}
  if (want && sha256(buf) !== want) throw new Error("checksum mismatch");
  return buf;
}

async function download(file) {
  const base = mirrorBase();
  if (base) {
    try {
      return await fromMirror(base, file);
    } catch (e) {
      console.warn(`hipmmcode: official download server failed (${e.message || e}); falling back to GitHub`);
    }
  }
  return fromGitHub(file);
}

async function main() {
  const file = `hipmmcode-${label()}.tar.gz`;
  const dir = path.join(__dirname, "dist");
  fs.mkdirSync(dir, { recursive: true });
  const tarball = path.join(dir, "hipmmcode.tar.gz");

  let buf;
  try {
    buf = await download(file);
  } catch (e) {
    console.error(`hipmmcode: download failed (${e.message || e})`);
    process.exit(1);
  }
  fs.writeFileSync(tarball, buf);

  execFileSync("tar", ["-xzf", tarball, "-C", dir], { stdio: "inherit" });
  fs.rmSync(tarball, { force: true });

  // chmod is meaningful only on unix; xattr quarantine clearing is macOS-only.
  if (!isWindows) {
    fs.chmodSync(path.join(dir, BIN_NAME), 0o755);
    try {
      execFileSync("xattr", ["-d", "com.apple.quarantine", path.join(dir, BIN_NAME)], { stdio: "ignore" });
    } catch (_) {}
  }

  // L1 default skills: release tarball ships `default-skills/` next to the
  // binary. Sync missing-only into ~/.hipmmcode/skills (same as first launch).
  // Best-effort — never fail the npm install if this step errors.
  try {
    const binPath = path.join(dir, BIN_NAME);
    if (fs.existsSync(path.join(dir, "default-skills", "MANIFEST.toml"))) {
      console.log("hipmmcode: installing default skills pack…");
      execFileSync(binPath, ["skill", "install-defaults"], {
        stdio: "inherit",
        env: {
          ...process.env,
          // Ensure the pack next to this binary is found even if PATH points
          // at an older hipmmcode.
          HIPMMCODE_DEFAULT_SKILLS_DIR: path.join(dir, "default-skills"),
        },
      });
    }
  } catch (e) {
    console.warn(
      `hipmmcode: default skills sync skipped (${e.message || e}); run \`hipmmcode skill install-defaults\` later`
    );
  }

  console.log("hipmmcode: installed — run `hipmmcode model` to configure a channel");
}

main().catch((e) => {
  console.error(`hipmmcode: install failed: ${e.message}`);
  process.exit(1);
});
