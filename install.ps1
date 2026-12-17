# hipmmcode installer for Windows — downloads the prebuilt binary
# (official download server first, GitHub Releases as the fallback).
#   irm https://raw.githubusercontent.com/HiPMMAI/hipmmcode/main/install.ps1 | iex
#
# Requires Windows 10+ (bundled `tar`) and PowerShell 5.1+.
# Windows PowerShell 5.1 does not enable TLS 1.2 by default: the one-liner that
# fetches this script must set it first, e.g.
#   [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; irm <url> | iex
# (this script then enables TLS 1.2 for its own downloads below).
$ErrorActionPreference = "Stop"

$repo = if ($env:HIPMMCODE_REPO) { $env:HIPMMCODE_REPO } else { "HiPMMAI/hipmmcode" }
# ~/.local/bin — same location the unix install.sh uses, so the install path
# is identical across macOS / Linux / Windows.
$installDir = if ($env:HIPMMCODE_INSTALL_DIR) { $env:HIPMMCODE_INSTALL_DIR } else { Join-Path $HOME ".local\bin" }

# Windows PowerShell 5.1 defaults to SystemDefault, which on older .NET may not
# negotiate TLS 1.2 — GitHub requires it. Force TLS 1.2 so the download works.
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Official download server, tried before GitHub. HIPMMCODE_MIRROR overrides the
# base URL; "off" (or "0"/"none") goes straight to GitHub — an empty value
# cannot be set on Windows. A custom HIPMMCODE_REPO without a mirror override
# also skips it (the server only has official builds). Must be the www. host:
# the bare domain redirects to an empty reply.
if ($null -ne $env:HIPMMCODE_MIRROR) {
    $mirror = $env:HIPMMCODE_MIRROR
} elseif ($null -ne $env:HIPMMCODE_UPDATE_MIRROR) {
    $mirror = $env:HIPMMCODE_UPDATE_MIRROR
} elseif ($env:HIPMMCODE_REPO) {
    $mirror = ""
} else {
    $mirror = "https://www.hipmmai.com/hipmmcode/releases"
}
$mirror = $mirror.Trim().TrimEnd('/')
if (@("0", "off", "none", "false", "disable", "disabled") -contains $mirror.ToLower()) { $mirror = "" }

$label = "windows-x64"
$asset = "hipmmcode-$label.tar.gz"

# The hash SHA256SUMS lists for $asset, lower-cased ($null if none).
function Get-ExpectedSha256([string]$sumsPath, [string]$name) {
    foreach ($line in Get-Content -LiteralPath $sumsPath) {
        $parts = -split $line
        if ($parts.Count -ge 2 -and $parts[1].TrimStart('*') -eq $name) { return $parts[0].ToLower() }
    }
    return $null
}

function Get-ActualSha256([string]$path) {
    (Get-FileHash -Algorithm SHA256 -LiteralPath $path).Hash.ToLower()
}

$tmp = Join-Path $env:TEMP ("hipmmcode-" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
try {
    $tarball = Join-Path $tmp "hipmmcode.tar.gz"
    $sums = Join-Path $tmp "SHA256SUMS"

    # 1) Official download server: the package and SHA256SUMS from latest/. Its
    #    checksum is mandatory — anything short of a verified match (unreachable,
    #    slow, missing file, mismatch) falls back to GitHub below.
    $fetched = $false
    if ($mirror) {
        $mirrorDir = "$mirror/latest"
        Write-Host "Downloading $mirrorDir/$asset ..."
        try {
            Invoke-WebRequest -Uri "$mirrorDir/SHA256SUMS" -OutFile $sums -UseBasicParsing -TimeoutSec 15
            Invoke-WebRequest -Uri "$mirrorDir/$asset" -OutFile $tarball -UseBasicParsing -TimeoutSec 600
            $expected = Get-ExpectedSha256 $sums $asset
            $actual = Get-ActualSha256 $tarball
            if ($expected -and $actual -eq $expected) {
                Write-Host "SHA256 verified."
                $fetched = $true
            }
            elseif ($expected) {
                Write-Host "SHA256 mismatch on the download server for $asset (expected $expected, got $actual); trying GitHub..." -ForegroundColor Yellow
            }
            else {
                Write-Host "The download server's SHA256SUMS has no entry for $asset; trying GitHub..." -ForegroundColor Yellow
            }
        }
        catch {
            Write-Host "Download server unavailable ($($_.Exception.Message)); trying GitHub..." -ForegroundColor Yellow
        }
        if (-not $fetched) {
            Remove-Item -Force -ErrorAction SilentlyContinue -LiteralPath $tarball, $sums
        }
    }

    # 2) GitHub Releases. The checksum is best-effort here (an older release
    #    may lack SHA256SUMS), but a mismatch is always fatal.
    if (-not $fetched) {
        $url = "https://github.com/$repo/releases/latest/download/$asset"
        Write-Host "Downloading $url ..."
        Invoke-WebRequest -Uri $url -OutFile $tarball -UseBasicParsing
        $expected = $null
        try {
            Invoke-WebRequest -Uri "https://github.com/$repo/releases/latest/download/SHA256SUMS" -OutFile $sums -UseBasicParsing -TimeoutSec 30
            $expected = Get-ExpectedSha256 $sums $asset
        }
        catch { }
        if ($expected) {
            $actual = Get-ActualSha256 $tarball
            if ($actual -ne $expected) {
                throw "SHA256 mismatch for ${asset}: expected $expected, got $actual"
            }
            Write-Host "SHA256 verified."
        }
    }

    # Windows 10+ ships bsdtar as `tar`; it reads .tar.gz natively.
    tar -xzf $tarball -C $tmp
    if ($LASTEXITCODE -ne 0) { throw "tar extraction failed" }

    New-Item -ItemType Directory -Force -Path $installDir | Out-Null
    $dest = Join-Path $installDir "hipmmcode.exe"
    try {
        Copy-Item -Force (Join-Path $tmp "hipmmcode.exe") $dest
    }
    catch {
        # The most common failure on Windows: the target hipmmcode.exe is still
        # running and holding a file lock, so the copy is denied. Give a clear,
        # actionable message instead of a cryptic access error.
        throw "Could not write $dest. If hipmmcode is currently running, close it (all terminals/tabs) and re-run the installer. Original error: $($_.Exception.Message)"
    }
}
finally {
    # Best-effort cleanup. Never let a cleanup failure mask the real error from
    # the try block (PS 5.1 can throw a non-suppressible error here on paths
    # with spaces), so swallow anything this throws.
    try { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue } catch { }
}

$exe = Join-Path $installDir "hipmmcode.exe"
Write-Host "Installed: $exe"
& $exe --version

# Add the install dir to the USER PATH (persisted) if it isn't already there.
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
$userPathEntries = @($userPath -split ';' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
$installDirNormalized = $installDir.TrimEnd('\')
$hasInstallDir = $userPathEntries | Where-Object {
    $_.Trim().TrimEnd('\') -ieq $installDirNormalized
}
if (-not $hasInstallDir) {
    $updatedUserPath = if ([string]::IsNullOrWhiteSpace($userPath)) {
        $installDir
    } else {
        "$userPath;$installDir"
    }
    [Environment]::SetEnvironmentVariable("Path", $updatedUserPath, "User")
    Write-Host "Added $installDir to your user PATH."
}

# Refresh PATH in this PowerShell process too, so hipmmcode works immediately
# after `irm ... | iex` without requiring the user to open a new terminal.
$machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
$refreshedUserPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
$pathParts = @($machinePath, $refreshedUserPath) | Where-Object {
    -not [string]::IsNullOrWhiteSpace($_)
}
$env:Path = $pathParts -join ';'
Write-Host "Refreshed PATH for this PowerShell session."

Write-Host "Get started:  hipmmcode model   (configure a channel)   then:  hipmmcode"
Write-Host "If this terminal still cannot find hipmmcode, open a new terminal or run:"
Write-Host '$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")'

# hipmmcode's full-screen UI targets a modern VT terminal. The legacy
# PowerShell 5.1 / conhost console lacks VT processing, glyph coverage, and
# alt-screen mouse scroll — colors, borders and the selection pointer render
# wrong there. Windows Terminal (preinstalled on Win11, free on Win10) fixes
# all of it. Nudge the user if they're on the legacy console.
if (-not $env:WT_SESSION) {
    Write-Host ""
    Write-Host "Tip: for the best experience, run hipmmcode in Windows Terminal" -ForegroundColor Yellow
    Write-Host "     (Start menu -> 'Terminal', or run 'wt'). The legacy console" -ForegroundColor Yellow
    Write-Host "     renders colors, borders and the cursor incorrectly." -ForegroundColor Yellow
}
