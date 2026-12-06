# HiPMMCode v1.3.16

Synced to v1.3.16. Tighter permission checks, steadier SDK and `-p` runs, MCP fixes, a new Interrupt hook and a round of professional UI updates. Packages are on the official download server: `curl -fsSL https://www.hipmmai.com/hipmmcode/releases/latest/install.sh | bash`, or on Windows `irm https://www.hipmmai.com/hipmmcode/releases/latest/install.ps1 | iex`.

- **Permissions.** deny / ask rules check every part of a compound command, including `$( … )` and backticks; PowerShell lines are judged statement by statement; `$'...'` is never read-only; "don't ask again" for Bash / PowerShell records command prefixes, so ask rules keep working; acceptEdits no longer auto-allows `McpConfig`; a managed `disableAutoMode` can't be undone by a subagent definition; an ask rule's card names the rule and its settings file and asks once; read-only commands outside the working folders get a read-only option.
- **Unchecked actions are errors.** In `-p` and SDK runs, actions auto mode refused because it could not check them are listed in `permission_denials` and make the result `is_error: true` with exit code 1 (`HIPMMCODE_DISABLE_UNCHECKED_ACTIONS_ERROR` turns this off).
- **SDK & stream-json.** Closing stdin no longer aborts the running turn; a non-UTF-8 byte no longer stops input; an interrupt sent before a turn starts is no longer lost; `initialize` is answered without an API key; `--permission-prompt-tool` gets the real `tool_use_id`; child processes get `HIPMMCODE_SESSION_ID`.
- **`-p` and resume.** Non-API failures end with an `error_during_execution` result; resumed sessions repair tool calls left without a result instead of failing with 400; one bad byte no longer makes an imported session unopenable.
- **MCP.** HTTP no longer mistakes a server request for the reply and fails malformed replies at once; SSE calls fail at once after the stream dies; same-named servers in two plugins no longer break each other; `/mcp enable|disable` takes a server name or `all`; `mcp list` / `mcp get` don't start user, plugin or managed stdio servers in an untrusted folder.
- **Hooks.** New `Interrupt` event when the main turn is interrupted; a warning when background hooks hit their wake limit; non-string `additionalContext` values are dropped with a note to the plugin.
- **Pro UI.** Redone `/help` and trust-folder dialog; better `/` menu search with argument completion; `shift+↑/↓` and `ctrl+x =/-` step the effort level; very long diffs collapse to line counts (ctrl+o shows all); clearer connection errors; `/status` adds the auth token source, estimated cost and diagnostics; transcript search no longer crashes when abandoned; prompt suggestions on by default.
- **Command line.** Unsupported subcommands exit with an error that names the hm alternative instead of being sent to the model as a prompt; `hipmmcode <command> --help` lists only that command's options; `license activate` picks the module from installed scene plugins; scene tools gain the generic names `scene_snippet` / `scene_script`.
- **Fixes.** Glob patterns that name a folder search only that folder; WebFetch gives up after 30 s without data; `/rewind` no longer deletes a file that was missing when an edit failed; leaving a worktree re-checks for new work before removing it; a tool call whose input is not an object no longer breaks later requests; a subagent's first page open is no longer refused because the mouse rests over the window.

**Platforms:** macOS (Apple Silicon / Intel / universal, Developer ID signed and notarized), Linux (x64 / arm64, static musl), Windows (x64, unsigned). Verify downloads with `SHA256SUMS`. Public tag: `v1.3.16`.

# HiPMMCode v1.3.15

Synced to v1.3.15. Adds license commands, scene plugins, read-only browser support, and UI commands.

- **License.** Adds license status and report commands.
- **Scenes.** Adds scene content, scene tools, and scene checks.
- **Browser.** Adds a read-only browser plugin path.
- **UI.** Adds the goal view, agent view command, and bang-run command entry.

**Platforms:** macOS (Apple Silicon / Intel / universal, Developer ID signed), Linux (x64 / arm64, static musl), Windows (x64, unsigned). Verify downloads with `SHA256SUMS`. Public tag: `v1.3.15`.

# HiPMMCode v1.3.13

A new friendly UI with buttons and panels instead of slash commands; the professional UI with subagents, background tasks and SDK events filled in; and a default model per channel when none is set.

- **Friendly UI.** `/ui friendly` (or `--ui friendly`, `HIPMMCODE_UI`, `ui.style`) opens a full-screen, button-driven interface on top of the same hm; it is for HiPMMCode platform members (Inclusive, Premium and VIP tiers), and after sign-in works offline for 7 days. The default button bar has Model, Permissions, Plan mode, New session, Tasks and Context, and you can add, remove and reorder buttons; the command panel lists every action in groups and is searchable. What the model does shows as step cards, and permission requests, questions and plan approvals are answered with a click. Five interface languages and six accent colours, light and dark; Chinese line breaking follows punctuation rules, and streaming doesn't flicker. With `TERM=dumb`, a non-UTF-8 terminal, a window under 50×16 or an unsupported launch flag, hm uses the professional UI instead. Adding and removing MCP servers and Remote Control work from sheets too. Input history carries across sessions, and a line starting with `!` runs a command. Channel, account, self-hosted gateway team management, about/update, scheduled tasks, memory, background sessions and more open from the command panel (six of them need the background connection); slash commands and their aliases run directly. "Rewind to here" rewinds the session, the code or both; `--agent`, `--add-dir`, `--mcp-config` and similar flags no longer fall back to the professional UI; a new scheduled task can be made Durable and kept across restarts; a read-only hooks sheet is new; the channel sheet follows the interface language; the diagnostics sheet now reads in Chinese (Chinese only for now) and counts a platform member sign-in. Buttons and features now use more standard names (such as "Rewind to here", "Permission mode", "Resume session", "View changes", "Diagnostics", "MCP servers" and "Subagents"; the permission modes are Ask each time, Accept edits, Plan mode, Bypass permissions, Auto mode and Don't ask), and the old names are still searchable.
- **A default model per channel.** OpenAI uses `gpt-6.2-astra`, anthropic Sonnet, anthropic-claude and platform members `claude-opus-5-5`; previously everything fell back to `gpt-4o-mini`. The model check runs in the background, so start-up is faster.
- **Subagents and teams.** A foreground subagent stuck on an unanswered permission prompt can move to the background (off by default); the Agent tool description is written for its caller; `HIPMMCODE_WORKER_CHECKIN_SCHEDULE` sends check-ins about work still running; agent definitions support `autoCompactWindow`.
- **Background tasks.** In `-p` runs background shells are time-limited and hm waits at most 10 minutes for them after the run instead of forever; stopped tasks say why; non-zero exit codes come with an explanation.
- **SDK and stream-json.** New `task_started`, `task_progress`, `task_updated` and `task_notification` events and `stop_task`; subagent messages forward only tool calls by default, everything with `--forward-subagent-text`; `--json-schema`, `-r` and `--permission-prompts none` are supported; cost and stats include subagents; on the Anthropic channel, assistant messages carry the server-side search and fetch blocks; in `-p` a PreToolUse hook can return `defer`, and `--resume` later runs the deferred tool.
- **Permissions and tools.** New settings `blockReadsOutsideWorkingDirectories` and `denyInsteadOfPrompting`; with an IDE connected, Edit and Write show the diff in the IDE for approval; GBK and similar encodings can be read; the protected-file list is complete; in bypass, commands with `&` are no longer stopped for a prompt (re-tested); in auto mode the first read outside the working directories asks a four-choice question, and calls the classifier lets through show `Allowed by auto mode`, and blocks show `N recent blocks by auto mode` above the composer.
- **MCP, hooks, settings, sessions.** An MCP 401 refreshes sign-in in the background instead of opening a browser, and oversized results go to a file; `managed-mcp.json` is supported, with new `mcp get` health checks, `mcp serve` and ReadMcpResourceDirTool; fourteen hook behaviours fixed; a wrongly typed setting is named; `--resume` takes a search term and fails on an unknown id; `/resume` can archive, with new `--from-pr` and `--tmux`; `/plan open` opens the plan in your editor. Alt+T opens a thinking on/off dialog, and `keybindings.json` knows every action name.
- **Models.** The GPT-6 family gets each model's own effort levels and no sampling parameters; Opus 5.5, Fable 5.2 and other new models get capability-based system prompts; `opusplan` and `[1m]` models work, and cost follows the model actually used; Claude models use short display names (such as `Opus 5.5`).
- **Dialogs.** General dialogs in the professional UI now use a 2-column left margin, and the key hints at the bottom of /effort, /help, /resume, /config, /permissions, /skills, /memory and others are clearer; long values in /status wrap instead of being cut off.
- **Fixes.** Command numbers jumping in fullscreen; control sequences from background shell output printed to the screen; a garbled composer after leaving the background shell sheet with Esc; Opus 5.5 failing with 400 under stream-json; WebSearch failing with 400 on the Claude subscription channel; new OpenAI models failing with 400 when tools are sent; `-p` idling about 6 minutes after subagents finished on official channels; 1-hour cache writes priced too low; link targets containing a newline treated as links in the professional UI; colour codes on the `Error:` prefix when writing to a file or pipe. NotebookEdit reports the new cell id after an insert and reads notebooks up to 100MB.

**Platforms:** macOS (Apple Silicon / Intel / universal, Developer ID signed), Linux (x64 / arm64, musl static), Windows (x64, unsigned). Verify downloads with `SHA256SUMS`. Public repo tag: `v1.3.13`.

# HiPMMCode v1.3.4

Grok no longer sends empty Artifact calls over and over.

- **Artifact takes flat parameters.** The parameters were eight separate shapes, one per action (a top-level `anyOf`). Grok could not fill them, sent only `{}`, and could repeat the empty call thousands of times in one reply. Every field is now at the top level and `action` picks one; an omitted `action` means publish; update, set_visibility and delete without `hash` fail at once. Tested on grok-4.7: a new page starts with `{"action":"quickstart"}`.

# HiPMMCode v1.3.3

No flicker or leftovers in the fullscreen terminal, Ctrl+Enter sends now, and searches and comparisons in Bash no longer show as failures.

- **Ctrl+Enter is [Send now].** In fullscreen, while a turn runs, Ctrl+Enter sends the composer line now (on an empty composer, the row at the front of the queue), as the [Send now] chip does. It needs a terminal that tells Ctrl+Enter apart (kitty, WezTerm, Ghostty, iTerm2 and others); in macOS Terminal Ctrl+Enter and Enter send the same byte, so press Enter twice. External editors (Ctrl+G, Ctrl+X Ctrl+E, `/editor`) and Ctrl+Z get the plain key encoding, so Esc and Ctrl+X work in nano and vim; `HIPMMCODE_KEYBOARD_PROTOCOL=0` turns it off. Also: clicking the suggested prompt fills the composer instead of sending it, Enter in fullscreen no longer flashes, and streaming redraws only the rows that changed.
- **Fewer red Bash results.** Exit 1 from `grep`/`rg` with no match, `diff` with differences, a false `test`/`[`, or `find` with unreadable directories is no longer a failure: it shows as "No matches found", "Files differ", "Condition is false" and so on (judged by the last command of a pipeline or chain; 2 and up still fail). The tool description also tells the model to add `|| true` to probes, check each step's output, remember files under `ssh` are remote, and put `host:` on every `rsync`/`scp` source.
- **No flicker or leftovers in fullscreen.** Every panel (model, effort, config, `/status`, `/cost`, rewind, MCP, agents, memory, copy, help and the rest) is now written over in place inside one synchronized update, so arrow keys no longer show it blank first; closing a panel no longer erases the bottom row first; a finished background task no longer leaves fullscreen, prints a line and repaints the whole screen; static pages like `/help` show their clear and content at once; `/model`'s "discovering models…" no longer erases the composer; Esc in `/help` returns straight to the prompt without an extra "press any key"; the pager scrolls without flashing rows.
- **Turning Remote Control off no longer hangs.** `/rc` and `/rcl` stop their background tasks first and wait at most 3 seconds for the goodbye, so an unresponsive relay no longer holds the prompt.
- **No old message after a turn.** Scrolling as a turn ends no longer fills the composer with an earlier prompt or `[Image #N]`: mouse reporting went off for a moment at the handoff, and macOS Terminal, iTerm2 and Ghostty then send the wheel as ↑, which recalled history. It now stays on for the whole fullscreen session. On Enter the composer empties and the message joins the transcript in the same frame, so the sent text no longer lingers and the cursor no longer blinks.
- **Red only for a real failure.** A running tool shows a gray dot, a finished command is green, and only a command that failed is red. A finished group of commands has no dot, so one `grep` with no match no longer paints the whole group red; Ctrl+O still shows the failed call in red.
- **Compaction keeps up with the context.** The context figure after `/compact` and after a model switch counts the tool definitions and keeps the last real reading, so it no longer jumps after the next message. Switching from a large window (DeepSeek, 1M) to a smaller one (Grok 4.7, 500k) compacts before the next message is sent instead of turning auto-compact off. The end-of-turn check uses the same figure as the bar, so "100% · 0% until auto-compact" now compacts. A compaction in the middle of a turn no longer crashes hipmmcode when the turn ends (`range start index … out of range`). `serve`/SDK sessions and `exec` now auto-compact too.
- **Snappier keys.** A turn no longer waits out a background check as it ends (up to 250 ms before); the git root and branch are cached (up to 50 entries), so the end of a turn starts 3 git processes instead of about 24; the `git:(main*)` footer is looked up in the background, so switching modes no longer stalls in a large repo; streaming redraws every 16 ms instead of 33 ms. Measured with a debug build in a 30,000-file repo: Shift+Tab 85→12 ms, Esc back to the prompt 406→81 ms, and a queued message is sent about 91 ms after the previous turn ends (about 214 ms before).
- **Live background shell details.** A background shell opened with ↓ refreshes its output and run time every second; a command that ends while you watch shows done; a permission prompt during a turn closes the panel for it.
- **Deletes in auto mode are judged, not always asked.** The `Bash(rm:*)` and other delete rules written by the `/allow` "everything except deletes" preset are left to auto mode in auto mode instead of always showing "Ask rule … overrides auto mode"; if auto mode judges the call risky it is refused and the model tries another way. Ask rules you wrote yourself still ask, and deletes outside auto mode still ask.
- **Video and speech use the native tools.** GenerateVideo and GenerateSpeech are no longer deferred, so the model stops scripting its own video around them. GenerateVideo is offered only on channels with a native video model (Grok Imagine, Tongyi HappyHorse); a Grok status check that hits a dropped connection, 429 or 5xx waits 5 seconds and asks about the same job again, so a paid video is no longer lost. GenerateSpeech works on every channel: without native speech, or when it fails, it synthesizes locally (edge-tts → macOS say → espeak-ng, a whole sentence at a time) and says so in the result. When native video fails, the model goes on with the new built-in `video-script` skill (storyboard first, whole-sentence subtitles and voice, a check before delivery). Image, video and speech tool rows show the first line of the prompt.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Verify downloads with `SHA256SUMS`. Public tag: `v1.3.3`. Desktop is versioned independently — do not make `desktop-v*` GitHub Latest.

# HiPMMCode v1.3.2

Image generation finishes on a slow network, the model calls GenerateImage instead of looking for another way, and `/status` shows where the session is saved.

- **Slow networks.** GenerateImage used to give up 250 seconds after sending, even while the finished image was still downloading through a proxy, and called it a `malformed response`. The wait for the render (300 s) and the download are now timed apart: a download that keeps moving is never cut, only 60 seconds without data counts as stalled, within 10 minutes in all, and a stall says the image was generated and the network is slow. The last poll of a membership image job is no longer cut at 60 seconds. Video downloads (now up to 60 minutes) and Grok speech work the same way.
- **GenerateImage is always offered.** No longer deferred behind ToolSearch, Turbo included. It is called directly for any picture: no design Skill, no drawing with code, no reading `apiKeys` or calling an image endpoint by hand, and a failure is reported instead of switching methods. GenerateVideo and GenerateSpeech stay deferred with the same rules.
- **Session file in `/status`.** A `Session file` row shows the absolute path of the session's JSON.
- **The status row on the phone too.** Under Remote Control the terminal's live row (`✻ Reading src/main.rs… (12s · ↓ 300 tokens · thinking)`) goes to the phone as drawn — at once when the action changes, else at most twice a second — so the phone shows the same progress, time and tokens. Only compacting was sent before, and the phone saw text appearing and nothing else.
- **The welcome screen on a narrow terminal.** On a phone in portrait the lines beside the mark (model, effort, channel, folder) wrap inside their column, or go under the mark when there is no room beside it. A long line used to run past the edge and wrap back over the mark.
- **The phone follows the terminal into another conversation.** After `/resume` into another conversation, or `/clear`, the phone's chat view shows the new one (it kept showing the old). A bare `/resume` sent from the phone no longer opens the terminal's picker, which the phone can neither see nor drive (`Resume cancelled`); it lists this folder's recent conversations instead, one `/resume <id>` line each.
- **The whole conversation on the phone after `/rcl` again.** Turning Remote Control on again in the same conversation (after closing the terminal, a `--resume`, or `/rcl` turned off in between) reattaches to its earlier remote session, which held only what was said while Remote Control was on, so the phone missed the turns in between. Now the phone is cleared and sent the whole conversation, as after `/resume`. Phone-started sessions are unchanged.

# HiPMMCode v1.3.1

The welcome screen now shows HM Bot in coloured braille dots. How a turn looks and behaves has been polished throughout.

- **Welcome mark.** A 12-row coloured braille HM Bot: spring antenna, gold headband, gold headset, winking smile and blue scarf.
- **Live status.** The spinner names the real action (`Reading`, `Writing`, `Running a web search`), with elapsed time, tokens and thinking.
- **ultrathink.** Typing `ultrathink` raises effort to xhigh, or the model's top level, for that turn. `CLAUDE_CODE_DISABLE_ULTRATHINK=1` turns it off.
- **Markdown.** Italic, bold italic, strikethrough, autolinks, nested ordered lists, quote bars, escapes and line-end backslashes render correctly. Unordered lists show `•`, `◦` and `▪` by nesting level; copied text keeps the `- `.
- **Steady streaming.** What you see while a reply is being written is what stays when it ends. The reply keeps a blank row below the tool group. An unfinished heading, list item or inline code waits until its line is done, a table appears once it is complete, and reasoning before a call no longer shows twice.
- **Line width.** On Linux and Windows a reply row fills the terminal, so a closing `。` stays on its line. macOS keeps two columns free for its wide `⏺`. Mixed Chinese and English still wraps by character.
- **Remote control.** The corner above the input shows the `/rc` and `/rcl` state (`● /rcl active`, `○ /rc /rcl off`); the effort stays in the footer. `/rcl` reaches the local relay directly, so a system proxy (Clash, Surge) no longer answers 502.
- **Local proxy.** With a proxy on this machine left in your shell profile (`HTTPS_PROXY=http://127.0.0.1:7890`) while the VPN is off, hipmmcode connects directly, so the platform membership channels work without the VPN. With the VPN on it goes through the proxy as before, and follows the VPN being switched on or off mid-session. Proxies on other machines are unaffected. For a third-party Grok gateway use `XAI_BASE_URL` + `XAI_API_KEY` (`GROK_MODELS_BASE_URL` is not a hipmmcode variable and leaves you on the official `api.x.ai`), and Grok works without the VPN too; `xai-oauth` (SuperGrok login) always goes to the official address.
- **A simpler way to make Artifacts.** For a web page, report or explainer the model first calls `Artifact` with `quickstart` for the design brief, writes the HTML page itself, looks at most once with `check`, then publishes; it no longer loads another design skill first or loops on screenshots. The brief decides the treatment first: introductions, reports and plans get a plain, polished page with no nav bar, call-to-action buttons, hero or band of number tiles; landing pages, games and tools get the editorial treatment. Pages are Chinese by default, colors are `:root` tokens, dark mode follows both the system and the viewer's own choice, and phone width keeps a 16px gutter with no sideways scroll. A page may start at `<title>`; the publisher adds the document around it. New: `check` (offline layout at desktop and phone widths, title, background, dark-theme shape), `edits` (change part of the file, then publish), `description` and `icon`; stylesheets, scripts and images beside the page are folded into one document. Pages that impersonate real people or organizations, fabricated records, or forms that collect credentials or payment details are never published, and a file someone else wrote is read in full before it is published. Markdown publishing, templates, the visualizer and enhance stay; the three templates and the visualizer now use Chinese font fallbacks, the three-state dark theme and the 16px gutter.
- **Grok images and video match the official docs.** `generate_image` takes `input_image` to edit one picture (a workspace image, an https URL or a data URI, sent to `/images/edits`, Grok channels only). `generate_video` caps reference images by model: 14 on `grok-imagine-video-1.5`, 7 on `grok-imagine-video`; aspect ratios add `21:9` and `5:2`. A video edit sends only the fields xAI takes (no duration, aspect or resolution); an extension's duration is the added part, 2–10 s, default 6; edits and extensions use `grok-imagine-video` as documented. All of this was checked with real generations through a sub2api gateway (2k, 21:9, image editing, 1080p, references with a last frame and voices, edit, extension).
- **No flash on the computer while a phone is connected.** When a phone sent a message or changed the permission mode, the fullscreen view used to drop to the plain terminal for a frame (showing the old inline transcript) and come back. Now, when what runs next is an ordinary prompt or just a footer repaint, it stays fullscreen and redraws in place; only slash commands and Bash lines, which print to the plain terminal, still switch out.
- **The phone's turn-end row matches the terminal.** At the end of each turn Remote Control sends the terminal's own row (`✻ Worked for 12s · done 22:49`) with the `result` (`turn_line`), so the phone shows the same duration, finish time and verb; nothing is sent when the terminal hides durations.
- **The company name is written right.** The identity paragraph now carries the Chinese full name 北京涌智星河科技有限公司 and says to write it as given; with only the English name, a Chinese answer could turn "YongZhi" into the wrong characters (永智).
- **Phone control.** New `/remote-control-sessions` (`/rcs`): every Remote Control session on this computer (`/rc`, `/rcl`, started from a phone) with the phones connected to each; disconnect or end one, show its QR code, disconnect a phone and remove its SSH key. `hipmmcode remote-control --list` prints the same list; `--disable` / `--enable` turn it off and on for the whole computer. Slash commands sent from a phone never leave a dialog waiting here: usage, status and context come back as text, and terminal-only commands say why they did not run. The phone can send pictures and PDFs (attached to that turn), complete `@` file paths in the session folder, and review the diff. It can also browse and open files in the session folder (sensitive files such as `~/.ssh` are refused) and pick up a saved conversation again (started with `--resume` in that session's tmux). A session started from a phone no longer stops at the folder-trust prompt. `/rcs` lists the sessions with Remote Control on; the terminals with it off wait behind one entry with their count, where typing finds one by title or folder and turns on `/rcl` or `/rc` in it (it connects once its current turn ends). On the command line, `hipmmcode remote-control --list --all` lists every terminal and `--start <pid>` turns one on (`--platform` for `/rc`). Long lists scroll. What was said before `/rc` or `/rcl` is synced to the phone too. A phone message no longer shows twice when recalled memories were put in front of it. When a phone connects, disconnects or reconnects, the computer terminal redraws only its corner instead of flashing the whole screen. Terminals opened from the phone and sessions started from it use 24-bit colour, so they look as they do on the computer.
- **Slash menu and MCP.** Fuzzy search ranks commands the same way. MCP servers get progress, elicitation forms, list refreshes, resource templates and argument completion.
- **Permissions.** `permissions.blockWritesOutsideWorkingDirectories` stops Write, Edit and NotebookEdit outside the working directories in every mode. A call a rule denies shows `Not run · permission denied` and the reason.
- **Shell timeouts.** A command that reaches its timeout moves to the background with the output so far.
- **Compaction.** A reply with no summary is asked for once more before falling back.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Check downloads against `SHA256SUMS`. Tag: `v1.3.1`. Desktop builds stay on their own version line. Do not mark `desktop-v*` as GitHub Latest. The 16-file upload set is `dist/upload-v1.3.1/`. GitHub Latest stays v1.2.3 until this release is published.

# HiPMMCode v1.3.0

The fullscreen terminal picks up the panels and session tools that were missing from the previous cut. Open them from the slash menu instead of leaving the screen.

- **Session tools.** Resume, rewind, import, and export stay inside the TUI. A restart returns to the same session.
- **Review and settings.** Code review, the diff, model, effort, theme, hooks, memory, and permissions each have their own panel.
- **Agents.** The footer lists teammates, and the agent tree shows who is working.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Check downloads against `SHA256SUMS`. Tag: `v1.3.0`. Desktop builds stay on their own version line. Do not mark `desktop-v*` as GitHub Latest. The 16-file upload set is `dist/upload-v1.3.0/`. GitHub Latest stays v1.2.3 until this release is published.

# HiPMMCode v1.2.3

On Windows, Ctrl+V pastes a copied picture. Drag-select copies the text, and Ctrl+V pastes that selection. A PowerShell script that contains Chinese is no longer read as the wrong encoding.

- **One Ctrl+V for pictures and text.** In PowerShell or Windows Terminal, a picture clipboard inserts `[Image #N]`. A text-only clipboard still pastes text.
- **Drag to copy.** Drag across the transcript and release. The bottom bar reports the copy, and Ctrl+V pastes that text.
- **Chinese PowerShell scripts.** A `.ps1` that contains Chinese is saved as UTF-8 with a BOM. Windows PowerShell 5.1 reads it as Unicode.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed, notarization accepted, standalone binary not stapled), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Check downloads against `SHA256SUMS`. Tag: `v1.2.3`. Desktop builds stay on their own version line. Do not mark `desktop-v*` as GitHub Latest.

# HiPMMCode v1.2.2

While a reply is being spoken, Pause and Stop stay on the bottom bar. A gray next-line suggestion no longer covers them.

- **Voice controls stay up.** `/voice talk` and `/voice speak` keep `Pause` and `Stop` for the whole playback. The suggestion hint returns after the audio finishes.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed, not notarized this cut), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Check downloads against `SHA256SUMS`. Tag: `v1.2.2`. Desktop builds stay on their own version line. Do not mark `desktop-v*` as GitHub Latest.

# HiPMMCode v1.2.1

AskUserQuestion no longer stacks two `Continuing…` lines or two empty input rows. A Chinese reply no longer leaves one wide character on its own line.

- **One status line.** The 100ms tick redraws the whole frame. It does not stamp `Continuing…` onto a remembered row. The empty hint stays on one row.
- **Chinese wrap.** Assistant text is wrapped once, so `可`, `严`, and `湾，` are not peeled onto a line by themselves. The user bar stops two columns short of the right edge.

**Platforms:** macOS (Apple Silicon, Intel, and universal; Developer ID signed, not notarized this cut), Linux (x64 and arm64, musl static), and Windows (x64, unsigned). Check downloads against `SHA256SUMS`. Tag: `v1.2.1`. Desktop builds stay on their own version line. Do not mark `desktop-v*` as GitHub Latest.

# HiPMMCode v1.2.0

The fullscreen TUI no longer leaves a frozen second `Continuing…` line. `hipmmcode update` can still find the latest CLI release when the GitHub API does not answer.

- **One status row.** After a question or leaving plan mode moves the spinner, the 100ms tick does not write `Continuing…` on the previous row.
- **Update without the API.** A failed latest-release call follows `releases/latest` and accepts only `vX.Y.Z`. Desktop tags are ignored.

**Platforms:** macOS (Apple Silicon, Intel, and universal), Linux (x64 and arm64, musl static), and Windows (x64). Check downloads against `SHA256SUMS`. Tag: `v1.2.0`. Desktop builds stay on their own version line. The 16-file upload set is `dist/upload-v1.2.0/` after packaging. Do not `gh release` or git push unless asked.

# HiPMMCode v1.1.6

The Grok effort menu matches the Grok client. Windows file tools no longer refuse a path only because of the `\\?\` prefix. The blue status stays up for the whole turn, and a real file path opens on a click.

- **Grok effort.** Unset Grok channels default to `high`. `/effort max` and `ultra` clamp to `xhigh`. The menu is Extended (`xhigh`), Heavy (`high`), Balanced (`medium`), and Faster (`low`).
- **Windows paths.** Read, Write, Edit, notebooks, patches, speech, and video treat `\\?\C:\…` and `C:\…` as the same file. `config.json` stays unreadable. A skill directory is shown without the `\\?\` prefix.
- **Status while generating.** The blue row stays for the whole turn and follows the current step. It no longer disappears after the first sentence.
- **Click a path.** A real file opens on a plain click, including `目录/index.html` in the working directory, Desktop, or Downloads.
- **Errors and the console.** A provider HTTP failure omits the host, IP, and port. Write and Edit settle to a short preview. PowerShell started from a GUI parent does not open a console window. Listing desktop windows does not require the Codex sky transport.

**Platforms:** macOS (Apple Silicon, Intel, and universal), Linux (x64 and arm64, musl static), and Windows (x64). Check downloads against `SHA256SUMS`. Tag: `v1.1.6`. Desktop builds stay on their own version line.

# HiPMMCode v1.1.5

Windows commands go straight to the local shell. Everyday Bash on macOS and Linux no longer waits on a second model check. After a normal turn, the input can show the next line in gray.

- **Windows.** PowerShell is passed to `-Command` as typed. It is no longer wrapped in `[ScriptBlock]::Create`. Auto mode no longer asks `grok-4.7` before every PowerShell command.
- **macOS and Linux.** Everyday commands such as `cargo build` and `git commit` run directly. `rm -rf /`, `curl | sh`, `git reset --hard`, and plan mode still go through the existing safety check.
- **While a reply is streaming.** Tool calls stay where they happened instead of piling up under the text. After the answer is on screen and no tool is running, the bottom row no longer keeps saying `Thinking…`.
- **Grok 4.7.** The context window is 500k. The top reasoning level is shown as `(xhigh)`, not `max`. Membership and the Grok channel use the same four levels: low, medium, high, and xhigh.
- **Prompt suggestions.** After a successful turn, when the input is empty and nothing is queued, hipmmcode predicts the next line and shows it in gray. Tab or Right Arrow accepts it. The request sends no temperature, no output cap, and no reasoning effort.

**Platforms:** macOS (Apple Silicon, Intel, and universal), Linux (x64 and arm64, musl static), and Windows (x64). Check downloads against `SHA256SUMS`. Tag: `v1.1.5`. Desktop builds stay on their own version line.
