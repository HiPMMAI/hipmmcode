# HiPMMCode v1.3.21 更新总结

写完代码后的提交、开 PR、审查和跟进可以交给 hm；新增网页版，不用终端也能用；两台电脑之间可以互传文件；子智能体、后台任务、监视器、权限确认和各个面板全面对齐 Claude Code 2.1.358。

- **`/web`：在浏览器里用当前对话。** 在终端输入 `/web`，当前对话就在浏览器里打开，两边实时同步，可以随时换着用。网页里能看改动和文件预览、切换会话和工作区、建定时任务、语音输入，有几种外观和深浅色可选。页面只在本机 `127.0.0.1` 打开。
- **两台电脑互传文件（尊享）。** 连着自己另一台电脑时，用 `/download <对方路径> [本机位置]`、`/upload <本机路径> [对方位置]`，或直接用一句话说。只限同一账号下你批准过的设备；密钥等敏感文件会拒绝，不覆盖已有文件，两边都留记录。两台电脑都要 1.3.21。
- **`/export` 按后缀决定内容。** `.md` 导出 Markdown，`.jsonl` 导出完整的原始对话记录，其余后缀照旧写屏幕文字。路径可以用 `~/` 开头。
- **用 `hipmmcode ssh` 连接时，拖选就能复制到本机剪贴板。**
- **`/ship`：把改动送成一个 PR，并跟进到合并。** 在 GitHub 仓库里输入 `/ship`，hm 会提交、推送、开 PR，审查代码并修好确认的问题，再继续看着它，最长 7 天。提交前和推送前各等 3 秒，按 `Esc` 就停。它不会合并，也不强推、不推默认分支。需要先装好并登录 `gh`。
- **`/steward`：看着已经开好的 PR。** 检查失败就修，有冲突就处理，有评论就回应，直到合并、关闭或满 7 天。没有变化时不花模型用量。`/steward stop` 停止。这两个命令都可以用环境变量 `HIPMMCODE_DISABLE_SHIP=1` 关闭。
- **`/code-review --stack`：一次审查一串叠着的分支。** 切到最上面的分支再运行，每条发现都写明属于哪个分支。
- **怎么配置，直接问 hm。** 文档站新增全部设置项、配置文件和环境变量的手册，以及一页“常用配置”。问 hm“怎么设置……”，它会查到对应的写法，也可以替你改好。
- **`/doctor prompt-audit`：检查提示词和说明文件。** 默认只出报告，你明说才改文件。
- **子智能体和后台任务。** 任务面板、子智能体页面、等待行和通知照 Claude Code 2.1.358 重做；父智能体会等它的下级做完再回报；命令转到后台、停止任务、恢复会话后的状态更准。
- **权限确认。** 子智能体在等确认时，主对话照常进行；“以后不再询问”给出的规则更贴合命令；带 `&` 的命令、读取工作目录以外的文件，不再被一条较窄的规则顺带放行，这类命令会比以前多问。
- **删除更安全。** 自动模式下看不出目标的 `rm`，执行时再核对一次；指向家目录、系统目录的删除会被拦下。
- **修好 Gemini 渠道每次都报 400。** 自带工具和 MCP 工具的参数写法会先转换成 Gemini 接受的格式，不再整轮报 `Invalid JSON payload`。
- **PDF 和图片。** GPT、Gemini 等渠道现在能收到读取的 PDF 和图片；渠道不支持时会改发文字说明，不再整轮报错。
- **`!` 命令和排队消息。** `!` 命令用 bash 执行、运行中显示输出，按 `Ctrl+C` 能停；用 `↑` 取回排队消息时，图片和 `!` 都保留。
- **MCP 和插件。** 插件自带的 MCP 服务器按 Claude Code 的规则命名和去重；需要登录的服务器会写明，不再显示成失败；`/mcp`、`/plugin`、`/skills`、`/hooks`、`/agents` 面板重新排版。
- **设置和菜单。** `/config`、`/model`、`/effort`、`/permissions`、`/memory`、`/usage` 和 `/` 菜单的显示与按键对齐；`/effort` 的改动按会话生效。
- **停止更彻底。** 通过 SDK 发出的停止会连后台子智能体一起停。
- **显示。** 窄窗口里的权限框、表格和长路径不再被截断；浅色主题的颜色补齐；少了几处多余的跳动。
- **修好偶发的界面卡死。** 回答恰好在标签标题动画跳动的瞬间结束时，界面会停住、按键没有反应；同时修好磁盘繁忙时执行 `/` 命令要卡一两秒、`/rewind` 生成摘要时按键失灵。
- **按 `←` 转到后台更稳。** 先做完手上这一步再转，不再打断正在执行的命令；电脑繁忙、后台启动慢时会继续等，不会两边同时跑；退出后台面板后，终端里不再留下残影。
- **`--effort` 在会员渠道上生效。** 以前登录状态一刷新，启动时指定的思考强度就被丢掉；现在整个会话都有效，也不会写进配置文件。
- **刚开始的对话也会标记为“使用中”。** 另一个终端或网页接续一个还开着的新对话时，会另开副本，不会两边写进同一份记录。
- **导出和手机上不再出现内部标记。** 后台任务、子智能体的完成通知现在显示成正常的一行。
- **`serve` 和 `acp` 同时开多个会话时互不影响。** 每个会话在自己的进程里运行，权限询问、技能授权和钩子只在自己的会话里起作用；一个会话出错，别的照常运行。关闭会话时，它起的命令和钩子会一起结束。
- **编辑器里（ACP）的权限询问不再被误拒。** 需要确认的操作会在编辑器里问你，信任的文件夹里还可以选“以后不再询问”。
- **同时开很多窗口更稳。** 几个窗口同时读写登录、套餐和远程控制的记录时，不会再互相覆盖，也就不会偶尔认不出套餐，或重新弹出已经同意过的 `/rc` 提示。
- **通过 SDK 登记的钩子回调现在会执行。** 以前登记了也不会执行，而且没有任何提示。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名并公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.21`。

# HiPMMCode v1.3.20 更新总结

用 `hm connect` 在本机操作另一台电脑上的 hm；命令还在跑时发的消息很快就能送到；电脑操作的权限问题可以自己处理好。压缩上下文的时机更准，连着 IDE 的会话不再互相挤掉。

- **新命令 `hm connect`。** 在本机使用另一台电脑（通常是服务器）上的 hm。对话、模型、文件和命令都在那台电脑上，本机只显示画面、接收输入。`hm connect <ssh主机>` 通过 SSH 连接，列出正在运行和已保存的对话；`hm connect --account` 通过平台账号连接（尊享档及以上），默认端到端加密。中途可以用 `/connect <主机>` 切过去，用 `/disconnect` 回来。
- **排队消息更快送达。** 前台命令在跑时按回车：大约 3 秒后命令转到后台继续跑，消息送给模型，以前要等 23 秒。`Ctrl+Enter`（立即发送）在更多终端的全屏模式下可用，已有的输出会保留。
- **电脑操作：权限。** `/computer-use` 能发现留给旧版助手的授权，可以直接清掉重新授权，不用重启 hm。报错会说清楚具体是哪种问题；macOS 上 `hipmmcode doctor` 会检查辅助功能和屏幕录制权限。
- **电脑操作：安全。** 助手只能由 hm 启动。直接运行助手、或模拟键盘鼠标的命令一律先询问，跳过确认模式下也一样；auto 模式下会先送审。
- **压缩上下文。** 是否压缩按服务器报告的用量判断，不再提前压缩；摘要在后台提前写好；按 Esc 可以取消正在进行的自动压缩。
- **IDE 连接。** 同一个工作区里的多个会话不再反复互相断开。以前这样会占满本机端口，导致 ssh 和网络请求失败。
- **auto 模式。** 更多渠道上只有有风险的命令才送审，构建、测试、`git commit` 和工作目录里的文件修改直接执行。
- **代理没开时直连。** 本机代理没有响应时，hm 和它启动的命令改为直接连接，代理恢复后自动用回代理。
- **命令更安全。** `find` 同时带 `-prune` 和 `-delete` 时拒绝执行，因为它会删掉本来要跳过的文件；对相对路径递归 `rm` 时会显示所在文件夹；刚发出消息的 0.6 秒内不弹权限确认框，避免误按。
- **界面。** 面板打开时背后的对话变暗；鼠标停在链接上显示网址；全屏状态栏不再重影、闪烁。
- **代码模式（实验）。** 设 `HIPMMCODE_CODE_EXPERIMENTAL_CODE_MODE=1` 后，模型可以写一段 JavaScript 连续调用多个工具。默认关闭。
- **修复。** 多个 hm 同时写入时，会话记录和钩子日志不再损坏；兼容一次给全工具参数的网关；按 Esc 停命令不再偶尔慢半秒。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名并公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.20`。

# HiPMMCode v1.3.19 更新总结

会话的第一句回得更快，DeepSeek 等渠道按需加载工具、请求更小；会员网关更稳；输入框、Shell 和文件读写的一批细节更顺手。

- **新会话的第一句更快出字。** hm 启动时就先连上渠道（或会员网关），第一轮不再等 TCP 和 TLS 握手。在经过代理的 Mac 上，第一次请求从约 3.8 秒降到 1.6 秒。
- **DeepSeek、Kimi、Qwen、GLM 按需加载工具。** 它们的 OpenAI 兼容渠道和 Anthropic 渠道一样，把工具放到 ToolSearch 后面按需加载：DeepSeek 每轮输入从约 5 万降到 2.1 万 token，缓存照样命中；MCP 服务晚连上也不会再把缓存作废。本地服务（LM Studio、MLX、Ollama）仍然带全部工具。
- **渠道列表顺序固定。** `/model` 和 `hm models` 里内置渠道按登记顺序、自定义渠道按名字排，每次启动都一样。
- **会员网关。** 上游拒收的请求不再由网关和会员两边各重试一遍（以前一条消息可能打上游约 25 次）；退路状态按会员分开记，一个会员被拒不再影响所有人。非 Anthropic 子渠道（DeepSeek 等）在上游要求时会带回之前的思考内容，不再每条带工具调用的消息都报错。网关升级后生效。
- **全屏与输入框。** 输入框为空时按 `Shift+←` 出现光标，可以选文字；`Ctrl+]` 打开光标处的链接。撤销（`Ctrl+_`）把粘贴、补全、调出的历史各算一步，还能找回被调出的历史替换掉的草稿；暂存的 `!` 或 `/` 命令要按 `Ctrl+S` 才回来，不再自己跑出来；用 `↑` 调回被停止的提示时，图片也一起回来。
- **Shell 与文件。** `.bash_profile` 这类启动文件里的 `cd` 不再让命令跑到别的目录；Linux 上 `pkill -f`、`pgrep -f` 不再匹配到执行它的命令自己；停止命令时不会误伤拿到同一个进程号的无关进程；Fedora 没装 `gettext` 时，输错命令不会再无限起 shell。读文件被中断后，不能再覆盖没看过的文件；没有 BOM 的 UTF-16 文件能正常读出；目录只读但文件可写时，设置照样能保存；配置文件保留滚动备份，设 `HIPMMCODE_RESTORE_CONFIG_FROM_BACKUP` 后，`hm -p` 能从备份恢复损坏的配置；插件市场更新时，旧副本挪进 `~/.hipmmcode/plugins/.trash`。
- **MCP、钩子和命令。** 服务器取消表单时表单会关掉；表单开着时调用不会超时；重连或登录不会取消正开着的表单。`UserPromptSubmit` 钩子能拿到 `attachments`；托管钩子没跑成时 `hm -p` 会在 stderr 提示；`/cd` 后新目录的说明文件会加载给钩子和子智能体；`/code-review` 支持 `--include-nits` 和 `--include-pre-existing`；子智能体回报时，不再把慢的 commit、push 挪到后台。
- **读屏和颜色。** 读屏模式下链接写出地址、`/tasks` 计时不再每秒刷新、菜单文本框能删词；设 `HIPMMCODE_ACCESSIBILITY=1` 后终端光标跟着选中行走；主题颜色更新，默认主题的灰字更清楚。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.19`。

# HiPMMCode v1.3.18 更新总结

同步到 v1.3.18（含 v1.3.17 的全部改动）。打断更少，会员渠道更稳更省，专业界面整体整理了一轮。安装包已上传到官方下载服务器：`curl -fsSL https://www.hipmmai.com/hipmmcode/releases/latest/install.sh | bash`，Windows 用 `irm https://www.hipmmai.com/hipmmcode/releases/latest/install.ps1 | iex`。

- **会员渠道。** 不再偶尔出现模型没思考、答非所问的回复；上一轮的思考内容原样带回，会话后续的请求直接读缓存，不再整段重写；系统提醒不再和问题连在一起；网关接受 `stop_sequences`，会员渠道上 auto 模式的安全审核可以正常工作。网关升级后即生效，会员机器不用升级。
- **打断更少。** auto 模式第一次读工作目录以外的文件不再询问（`permissions.blockReadsOutsideWorkingDirectories` 仍然会拦）；acceptEdits 下 `mv` 只在会覆盖已有文件时询问；设置顶层的 `"defaultMode": "default"` 让会话以手动模式启动。
- **搜索和取网页。** macOS 和 Linux x86_64 版里，模型用内置的 `find`/`grep` 搜索，不再提供 Glob/Grep（在 `--tools` 里写上，或设 `HIPMMCODE_SYSTEM_GREP=1` 可找回）；订阅和会员渠道上的网页搜索改为本机工具；WebFetch 在本机取网页，手动模式下会询问，`-p` 没有放行规则时拒绝。
- **计划审批和提问。** 同一条消息里写好又提交的计划，卡上显示最新内容；在卡上按 Esc 就是拒绝，这一轮结束，仍留在计划模式。提问对话框重做：在任何选项上打字都能用自己的话回答，`ctrl+g` 用编辑器打开，按 Esc 真正结束这一轮。
- **工作目录。** 启动时 `--add-dir` 给的目录会加载里面的技能、命令和智能体；经软链路径启动时，输入的路径也算工作目录。
- **新设置 `timezone`。** 日期显示、网关按天统计用量默认用北京时间；`hm config set timezone=utc`、`timezone=beijing` 或 `timezone=+09:00`；`HIPMMCODE_TZ` 优先。
- **SDK 与 `-p`。** 每个 `assistant` 事件带本次请求的用量；Stop 钩子生效；只有后台命令在跑时会话可报告空闲；`result` 先输出，收尾在后；每次 `-p` 最多一条提示建议；钩子超时按事件有默认值（多数 600 秒，`UserPromptSubmit`、切换模型和 `Interrupt` 为 30 秒）。
- **专业界面。** `/sandbox` 有自己的面板；`/fork` 不带提示也能用；只执行过命令的会话 `/rename` 也能起名；`/` 菜单、`/help`、`/stats`、`/config`、`/import`、`/permissions` 等版式整理，底栏贴底；`ctrl+r` 历史搜索是单独面板；改动面板可聚焦（`ctrl+x tab`）、关闭（`ctrl+x x`）、调宽（`ctrl+x` 加方向键），`[ ask ]` 把文件改动带进下一条提示；新增 `/tps`（默认关），每轮结束显示输出速度。
- **修复。** Edit 不再改写混用 CRLF 和 LF 的文件里未改动行的换行符；压缩对话直接写摘要，更快；后台面板不再等网络请求；`/resume` 立刻打开再在后台读会话列表。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名并已公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.18`。

# HiPMMCode v1.3.16 更新总结

同步到 v1.3.16。权限检查更严，SDK 和 `-p` 更稳，修了一批 MCP 问题，新增 Interrupt 钩子，专业界面也有一轮更新。安装包已上传到官方下载服务器：`curl -fsSL https://www.hipmmai.com/hipmmcode/releases/latest/install.sh | bash`，Windows 用 `irm https://www.hipmmai.com/hipmmcode/releases/latest/install.ps1 | iex`。

- **权限。** deny / ask 规则逐段检查复合命令，包括 `$( … )` 和反引号里的命令；PowerShell 按语句逐条判断；含 `$'...'` 的命令不再判为只读；Bash / PowerShell 的“不再询问”只记命令前缀，ask 规则继续有效；acceptEdits 不再自动放行 `McpConfig`；托管的 `disableAutoMode` 不会被子智能体定义重新打开；ask 规则的确认卡写明规则和所在设置文件，只问一次；只读命令访问工作目录外时给出“只允许读取”的选项。
- **未能检查的操作算作错误。** `-p` 和 SDK 运行中，auto 模式因无法检查而拒绝的操作写进 `permission_denials`，结果改为 `is_error: true`、退出码 1（设置 `HIPMMCODE_DISABLE_UNCHECKED_ACTIONS_ERROR` 可关闭）。
- **SDK 与 stream-json。** 关闭 stdin 不再中止正在跑的回合；输入里的非 UTF-8 字节不再让读取停下；回合开始前发来的 interrupt 不再丢失；没有 API key 也会回应 `initialize`；`--permission-prompt-tool` 拿到真实的 `tool_use_id`；子进程能拿到 `HIPMMCODE_SESSION_ID`。
- **`-p` 与恢复会话。** 非 API 错误也会输出 `error_during_execution` 结果；恢复会话时补齐没有结果的工具调用，不再报 400；个别坏字节不再让导入的会话打不开。
- **MCP。** HTTP 不再把服务端请求当成调用结果，畸形回复直接失败；SSE 断开后的调用立即失败；两个插件的同名服务器不再互相影响；`/mcp enable|disable` 要写服务器名或 `all`；在未信任的文件夹里，`mcp list` / `mcp get` 不启动用户、插件和托管的 stdio 服务器。
- **钩子。** 新增 `Interrupt` 事件（主对话回合被打断时触发）；后台钩子唤醒达到上限时弹出提示；`additionalContext` 里不是字符串的内容会被去掉并告知插件。
- **专业界面。** `/help` 和信任文件夹对话框改版；`/` 菜单搜索更准，并能补全参数；`shift+↑/↓`、`ctrl+x =/-` 调整推理强度；很长的 diff 只显示增删行数（ctrl+o 看全部）；连接错误写明原因；`/status` 增加 token 来源、预估费用和诊断信息；放弃转录搜索时不再崩溃；提示建议默认开启。
- **命令行。** 不支持的子命令报错退出，并说明 hm 里用什么代替，不再当成提示词发给模型；`hipmmcode <子命令> --help` 只列该子命令的选项；`license activate` 按已安装的场景插件自动选模块；场景工具新增通用名 `scene_snippet` / `scene_script`。
- **修复。** Glob 写了文件夹时只搜那个文件夹；WebFetch 30 秒没有数据就放弃；`/rewind` 不再误删编辑失败时原本不存在的文件；退出 worktree 删除前重新检查有没有新内容；工具参数不是对象时不再影响后续请求；子智能体第一次打开网页不再因为鼠标停在窗口上被拒。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名并已公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.16`。

# HiPMMCode v1.3.15 更新总结

同步到 v1.3.15。补齐许可证命令、场景插件、浏览器只读能力和界面命令。

- **许可证。** 新增许可证查看和报告命令，方便核对当前安装的授权状态。
- **场景插件。** 新增场景内容、场景工具和场景校验，支持按场景加载能力。
- **浏览器只读。** 新增浏览器只读插件接口，避免只读场景误用写入操作。
- **界面。** 新增目标视图、代理视图命令和 `!` 直接运行命令的入口。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.15`。

# HiPMMCode v1.3.14 更新总结

友好界面换了一套更像桌面应用的外观，新增“VS Code 2026 Dark”主题和“跟随终端”颜色模式；浏览器自动化可以只为当前会话换浏览器，并修复 macOS 上开不了新标签页的问题。

- **友好界面外观。** 宽屏（118 列以上）自动显示左侧边栏：新建会话、最近会话列表（可单独滚动，点一下切换）、常用入口；`Ctrl+\` 或顶栏 `◧` 收起展开，96 列以上也能手动打开。顶栏显示文件夹和会话名，点会话名可以重命名。卡片、面板、信任页、授权页改为圆角细线框；输入 `/` 或 `@` 时贴着输入框弹出小浮层，不再压暗整屏，`/` 列表按最近使用排序，Tab 补全命令。新增 `Ctrl+F` 对话内查找；点右侧滚动条直接跳转；Markdown 代码块加圆角外框（复制时不带边框）；底部状态栏压成一行；空输入时显示一行淡色快捷键提示；面板动画更快。`Alt+K`（输入框为空时也可按 `Ctrl+K`）打开命令面板。左侧最近会话按今天、昨天、7 天内、更早分组；超长代码块默认折叠，点开展开，复制后就地显示“✓ 已复制”；对话区滚动条可以拖动，`Alt+↑/↓` 按轮次跳转；“查看变更”可以一键全部展开或收起；草稿 3 行以上时显示行数和字数。钩子表单改为先选触发事件再填命令。
- **新主题“VS Code 2026 Dark”。** 按 VS Code 默认“2026 Dark”终端里专业界面的配色调出：底色 `#191a1b`、正文 `#cccccc`、强调色 `#57a5cb`；卡片和填充稍亮一档，文件名用 `#ce9178`，在深色和 256 色终端下都分得开。在“设置 → 主题色”的主题商店里选择。
- **新颜色模式“跟随终端”。** “设置 → 深浅色”多了“跟随终端”：页面底色就是终端自己的背景色，卡片和填充按底色自动提亮（浅色终端则压暗），主题色另选。启动时会向终端查询一次背景色（最多等 0.1 秒），终端不回答时用深蓝。
- **浏览器自动化：本会话设置。** 浏览器配置文件（hm 专用 / 我的 Chrome）、无界面模式、操作提示标记可以只对当前会话生效，不写配置、不用重连，下一次用浏览器时按新设置连接，优先于环境变量和设置文件。友好界面在“电脑与浏览器”面板里直接点选；专业界面在 `/computer-use` 面板里用方向键切换，或用 `/computer-use browser mine|own|headless on|off|presence auto|off|always`；`/computer-use status` 会标出哪几项是本会话设置的。“我的 Chrome”需要先在 `chrome://inspect/#remote-debugging` 打开远程调试。
- **问题修复。** macOS 上 hm 专用的 Chrome 关掉全部窗口后进程还在，hm 再开标签页时一直报 `Failed to open new tab - no browser is open`；现在会自动新开窗口。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.14`。

# HiPMMCode v1.3.13 更新总结

新增友好界面：用按钮和面板代替斜杠命令；专业界面补齐子代理、后台任务和 SDK 事件；没设模型时按渠道选默认模型。

- **友好界面。** 输入 `/ui friendly`（或 `--ui friendly`、`HIPMMCODE_UI`、`ui.style`）进入全屏的按钮式界面，背后是同一个 hm；面向 HiPMMCode 平台会员（普惠、高级、尊享三档），登录后凭证 7 天内断网也能用。默认按钮栏有模型、权限、计划模式、新建会话、任务、上下文，按钮可以自己增删排序；功能面板分组列出全部操作，可搜索。模型做事的过程按步骤卡显示，权限确认、提问、计划确认都是点按钮回答。界面语言 5 种、主题色 6 种，支持深色和浅色；中文按标点禁则折行，流式输出不闪。终端是 `TERM=dumb`、不是 UTF-8、窗口小于 50×16，或用了还不支持的启动参数时，自动用专业界面。MCP 服务的添加删除和远程控制也能在面板里完成。输入历史跨会话保留，以 `!` 开头可以直接运行命令。渠道、账号、自建网关的团队成员管理、关于与更新、定时任务、记忆、后台会话等面板都能在功能面板里打开（其中 6 个面板要连上后台才能用）；斜杠命令和别名都能直接执行。“从此处回退”可以回退会话、代码或两者；`--agent`、`--add-dir`、`--mcp-config` 等启动参数不再退回专业界面；新建定时任务可选“持久保留”，重启后仍在；新增钩子面板（可以添加、删除钩子，点设置文件直接打开编辑，改动下个会话生效）；渠道面板跟随界面语言；环境诊断面板改为中文（目前只有中文），平台会员登录也算已登录。按钮和功能名称统一为更规范的说法（如“从此处回退”“权限模式”“恢复会话”“查看变更”“环境诊断”“MCP 服务”“子代理”，权限模式叫逐项确认、自动接受编辑、计划模式、跳过确认、智能审批、自动拒绝），旧名称仍可搜索。
- **没设模型时按渠道选默认模型。** OpenAI 用 `gpt-6.2-astra`，anthropic 用 Sonnet，anthropic-claude 和平台会员用 `claude-opus-5-5`；原来一律回落到 `gpt-4o-mini`。模型校验改到后台，启动更快。
- **子代理与多智能体。** 前台子代理卡在没人回答的权限确认上时可以转到后台（默认关闭）；Agent 工具说明按调用方生成；`HIPMMCODE_WORKER_CHECKIN_SCHEDULE` 定时提醒仍在跑的工作；代理定义支持 `autoCompactWindow`。
- **后台任务。** `-p` 模式下后台 shell 有时限、结束后最多等 10 分钟，不再无限等待；任务被停止时写明原因；非 0 退出码附带解释。
- **SDK 与 stream-json。** 新增 `task_started`、`task_progress`、`task_updated`、`task_notification` 事件和 `stop_task`；子代理消息默认只转发工具调用，`--forward-subagent-text` 转发全部；支持 `--json-schema`、`-r`、`--permission-prompts none`；费用和统计计入子代理；Anthropic 渠道下，assistant 消息带上服务端搜索和抓取的块；`-p` 下 PreToolUse 钩子可以返回 `defer`，之后用 `--resume` 补跑被延后的工具。
- **权限与工具。** 新设置 `blockReadsOutsideWorkingDirectories`、`denyInsteadOfPrompting`；连接 IDE 时 Edit / Write 在 IDE 里看对比并确认；GBK 等编码的文件能读；受保护文件清单补全；bypass 下带 `&` 的命令不再被拦下询问（已复测）；auto 模式下第一次读工作目录以外的文件时弹四选项确认，分类器放行的调用显示 `Allowed by auto mode`，拦下时输入框上方提示 `N recent blocks by auto mode`。
- **MCP、钩子、设置、会话。** MCP 遇到 401 在后台刷新登录、不弹浏览器，超大结果存文件；支持 `managed-mcp.json` 统一管控，新增 `mcp get` 健康检查、`mcp serve` 和 ReadMcpResourceDirTool；钩子修正 14 项；设置类型写错时指出是哪一项；`--resume` 可按关键词查找，ID 不存在时报错；`/resume` 支持归档，新增 `--from-pr`、`--tmux`；`/plan open` 用编辑器打开计划。Alt+T 改为“思考开 / 关”对话框，`keybindings.json` 认得全部动作名。
- **模型。** GPT-6 系列按各型号的思考强度档位发送、不再发采样参数；Opus 5.5、Fable 5.2 等新模型按能力注入系统提示；`opusplan` 和 `[1m]` 模型可用，费用按实际模型计算；Claude 模型改用简短显示名（如 `Opus 5.5`）。
- **对话框。** 专业界面的通用对话框左边距改为 2 格，/effort、/help、/resume、/config、/permissions、/skills、/memory 等的底部按键提示改得更清楚；/status 里过长的值换行显示，不再截断。
- **问题修复。** 全屏执行命令时编号反复跳动；后台 shell 输出里的控制序列原样打到屏幕上；后台 shell 面板按 Esc 后输入框乱码；stream-json 下 Opus 5.5 报 400；WebSearch 在 Claude 订阅通道报 400；OpenAI 新模型带工具时报 400；`-p` 下子代理完成后官方渠道空等约 6 分钟；1 小时缓存写入的费用算低；专业界面里带换行的链接地址被当成链接；报错输出到文件或管道时 `Error:` 仍带颜色码。NotebookEdit 插入后报新单元格 id，读取上限 100MB。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.13`。

# HiPMMCode v1.3.4 更新总结

Grok 调用 Artifact 不再只发空参数、反复重试。

- **Artifact 参数改为平铺。** 原来的参数按 8 种用法分成 8 套（顶层 `anyOf`），Grok 填不进去，只会发出空参数 `{}`，同一次回复里能连发上千个空调用。现在所有参数列在顶层，`action` 选一种；不写 `action` 时按 publish 处理；update、set_visibility、delete 缺 `hash` 时直接报错。用 grok-4.7 实测：新建页面时第一步正常发出 `{"action":"quickstart"}`。

# HiPMMCode v1.3.3 更新总结

全屏终端不再闪屏、不留残影；Ctrl+Enter 立即发送；Bash 的搜索、比较类命令不再误报失败。

- **Ctrl+Enter 等于「Send now」。** 全屏模式下回合进行中，Ctrl+Enter 把输入框里的话立即发送（输入框为空时，立即发送排在最前的那条），和点「Send now」一样。需要能区分 Ctrl+Enter 的终端（kitty、WezTerm、Ghostty、iTerm2 等）；macOS 自带终端里 Ctrl+Enter 和回车发的是同一个字符，请连按两次回车。打开外部编辑器（Ctrl+G、Ctrl+X Ctrl+E、`/editor`）和 Ctrl+Z 挂起时会先恢复普通按键，nano、vim 里 Esc 和 Ctrl+X 照常可用；`HIPMMCODE_KEYBOARD_PROTOCOL=0` 可以关掉。另外，点建议提示只填进输入框、不再直接发送；全屏回车不再闪一下；流式输出时只重画有变化的行。
- **Bash 命令少报红。** `grep`/`rg` 没搜到、`diff` 有差异、`test`/`[` 条件不成立、`find` 部分目录不可读时返回的 1 不再算失败，显示为「No matches found」「Files differ」「Condition is false」等结果（看的是管道/命令链最后一段，2 及以上仍算失败）；工具说明也提醒模型：探测类命令加 `|| true`、先看每步输出再继续、`ssh` 里的文件在远端、`rsync`/`scp` 每个源都要带 `host:`。
- **全屏不再闪屏、不留残影。** 模型、思考强度、配置、`/status`、`/cost`、回退、MCP、Agents、记忆、复制、帮助等所有面板改成「逐行原地覆盖」并放在同步更新里，按方向键不再先空白再出现；面板关闭时不再先擦最后一行；后台任务完成时不再退出全屏、打印一行再整屏重画；`/help` 等静态页的清屏和页面内容一次显示；`/model` 的「discovering models…」不再擦掉输入框；`/help` 按 Esc 直接回到输入框，不再多一行「press any key」；分页器滚动不再逐行闪。
- **关闭远程控制不再卡住。** 关掉 `/rc`、`/rcl` 时先停后台任务，再发告别消息，最多等 3 秒；中转站不响应时也能马上回到输入框。
- **执行完不再自动冒出旧消息。** 一轮刚结束时滚动滚轮，输入框里不会再出现以前发过的消息或 `[Image #N]`。原因是交接时鼠标上报会短暂关闭，macOS 终端、iTerm2、Ghostty 会把这时的滚轮当成 ↑ 键，调出了历史记录；现在全屏期间鼠标上报一直开着。回车发送时，输入框清空和消息进入对话记录在同一帧完成，不再残留已发出的文字，光标也不会闪出来。
- **只有真正失败的才是红点。** 运行中是灰点，命令成功是绿点，只有失败的命令是红点。一组命令跑完后不显示点，组里某个 `grep` 没搜到也不会把整组标红；按 Ctrl+O 展开仍能看到失败的那条是红色。
- **上下文和压缩跟得上。** `/compact` 后和切换模型后显示的上下文算上了工具定义，并保留上一次的真实用量，发下一条消息时不再突然变大。从大窗口模型（DeepSeek，100 万）切到小窗口模型（Grok 4.7，50 万）时，会在发出下一条消息前先压缩，而不是把自动压缩关掉。回合结束时判断压缩用的数和底部条一致，显示「100% · 0% until auto-compact」就会压缩。回合中途压缩后，回合结束时不再崩溃退出（`range start index … out of range`）。`serve`/SDK 会话和 `exec` 模式也会自动压缩了。
- **操作更跟手。** 排查卡顿：一轮结束时不再白等后台检查（原来最多 250 毫秒）；git 根目录和分支改为缓存（最多记 50 条），每轮结束启动的 git 进程从约 24 个降到 3 个；底栏的 `git:(main*)` 改到后台查询，大仓库里切换模式不再卡；流式输出的刷新间隔从 33 毫秒改为 16 毫秒。在 3 万个文件的仓库里用调试版实测：Shift+Tab 85→12 毫秒，Esc 中断后回到输入框 406→81 毫秒，排队的消息在上一轮结束后约 91 毫秒发出（原来约 214 毫秒）。
- **后台 shell 详情实时更新。** 按 ↓ 打开某个后台 shell，输出和运行时长每秒刷新；查看时命令结束会直接显示 done；回合中弹出权限确认时，面板自动让开。
- **auto 模式下删除不再固定弹窗。** `/allow`「除删除外全部允许」预设写入的 `Bash(rm:*)` 等删除规则，在 auto 模式下交给 auto 模式判断，不再弹「Ask rule … overrides auto mode」；判断有风险时拒绝执行，让模型换个做法。你自己写的 ask 规则仍要手动确认，非 auto 模式下删除照旧确认。
- **生视频、配音走原生工具。** GenerateVideo、GenerateSpeech 不再延迟加载，模型不会再绕开它们自己写脚本拼视频。GenerateVideo 只在接好原生视频模型的渠道（Grok Imagine、通义 HappyHorse）提供；Grok 查询进度时遇到断网、429、5xx 会等 5 秒继续查同一个任务，不再已经扣费却拿不到视频。GenerateSpeech 所有渠道都能用：渠道没有原生语音或原生失败时，改用本机合成（edge-tts → macOS say → espeak-ng，整句合成），结果里写明「本地合成」。原生生视频失败时，自动改用新的内置技能 `video-script` 用脚本做（先出分镜，字幕和配音按整句，交付前自检）。生图、生视频、配音的工具行会显示提示词首行。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.3`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。16 件上传集在 `dist/upload-v1.3.3/`。GitHub Latest 在发布前仍是 v1.2.3。

# HiPMMCode v1.3.2 更新总结

网络慢时生图也能收完，模型直接调用 GenerateImage，`/status` 显示会话文件路径。

- **网络慢也能收完。** 等生成（300 秒）和接收数据分开计时，数据还在传就不打断，连续 60 秒没有数据才算卡住，总上限 10 分钟（原来是从发请求起 250 秒，图已生成也会被掐断，并误报 `malformed response`）。卡住时报错写明网络较慢、不是提示词的问题。会员网关最后一次轮询取图不再在 60 秒截断。视频下载改为 60 分钟、按进展判断；Grok 语音同样处理。
- **GenerateImage 始终可用。** 不再延迟加载（含 Turbo）。描述写明直接调用、不用设计技能或代码画图、不读密钥、不自己调接口、失败如实告知。GenerateVideo、GenerateSpeech 仍延迟加载，带同样规则。
- **`/status` 显示会话文件。** `Session ID` 下面多一行 `Session file`，是会话 JSON 的绝对路径。
- **手机上也有终端的状态行。** 远程控制时，终端那一行 `✻ Reading src/main.rs… (12s · ↓ 300 tokens · thinking)` 原样发给手机（动作变化时立刻发，否则最多每秒两次），手机上看到的进度、用时和 token 数和电脑一致。原来只发「正在压缩」，手机上只看得到字在出。
- **窄屏启动页不再遮挡标志。** 手机竖屏这类窄终端里，标志右边的文字（模型、推理强度、渠道、目录）在右栏里折行；连右栏都放不下时，文字放到标志下面。原来过长的一行会被终端折回行首，盖住标志。
- **手机跟着终端换对话。** 终端里 `/resume` 换到另一段对话、或 `/clear` 清空后，手机的聊天视图跟着换成新对话（原来一直停在旧对话）。从手机发不带参数的 `/resume`，不再打开手机看不到的终端选择器、回一句 `Resume cancelled`，而是列出这个文件夹最近的对话，每行一条 `/resume <id>`。
- **重开 `/rcl` 后手机看到完整对话。** 同一段对话里再次开启远程控制（关过终端、`--resume` 回来、中途关过 `/rcl`）时，会复用上次的远程会话，但其中只有远程控制开着时说的内容，中间那段手机上看不到。现在复用时先清空手机上的显示，再补发整段对话（和 `/resume` 相同），手机和电脑一致。手机发起的会话不受影响。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.2`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。16 件上传集在 `dist/upload-v1.3.2/`。GitHub Latest 在发布前仍是 v1.2.3。

# HiPMMCode v1.3.1 更新总结

启动页换成彩色点阵的 HM Bot。一轮对话的显示和行为全面打磨。

- **启动标志。** 启动页左边是 12 行彩色盲文点阵的 HM Bot：弹簧天线、金头箍、金耳机、眨眼笑脸和蓝围巾。
- **实时状态。** 转圈行写出正在做的事（`Reading`、`Writing`、`Running a web search`），带用时、token 数和思考状态。
- **ultrathink。** 输入 `ultrathink`，这一轮的推理强度升到 xhigh，模型不支持时升到最高档。`CLAUDE_CODE_DISABLE_ULTRATHINK=1` 可以关掉。
- **Markdown。** 斜体、粗斜体、删除线、自动链接、嵌套有序列表、引用竖线、转义和行尾反斜杠，都能正确显示。无序列表按层级显示 `•`、`◦`、`▪`，复制出来仍是 `- `。
- **生成中不跳动。** 回复写的过程中看到的，就是写完后留下的样子。工具行和下面的回复之间保持一个空行；没写完的标题、列表项、行内代码等这一行写完再显示；表格整张写完才出现；调工具前的思考不再显示两次。
- **换行宽度。** Linux 和 Windows 上，回复每行写满整个终端，句末的 `。` 不会单独掉到下一行。macOS 上 `⏺` 圆点占两格，仍留出两列。中英混排继续按字换行。
- **远程控制。** 输入框右上角显示 `/rc`、`/rcl` 的状态（`● /rcl active`、`○ /rc /rcl off`），推理强度留在底栏。`/rcl` 直连本机中转，开着 Clash、Surge 这类系统代理时不再报 502。
- **本机代理。** `~/.zshrc` 里留着 `HTTPS_PROXY=http://127.0.0.1:7890` 这类指向本机的代理、但 VPN 没开时，hipmmcode 自动直连，平台会员渠道不开 VPN 也能用。VPN 开着就照常走代理，中途开关也会跟着切换。指向其他机器的代理不受影响。第三方 Grok 网关请用 `XAI_BASE_URL` + `XAI_API_KEY`（`GROK_MODELS_BASE_URL` 不是 hipmmcode 的变量，写了会落回官方 `api.x.ai`），这样不开 VPN 也能用 Grok；`xai-oauth`（SuperGrok 登录）始终连官方地址。
- **Artifact 做页面的流程简化。** 要做网页、报告、讲解页时，模型第一步调用 `Artifact` 的 `quickstart` 拿到设计规范，然后自己写 HTML 页面，最多用 `check` 检查一次就发布，不再先加载其他设计技能，也不再反复截图。规范要求先判断处理方式：介绍、报告、方案这类页面朴素精致，不加导航栏、行动按钮、大标题区和数字卡片带；落地页、游戏、工具才用更有设计感的处理。页面默认中文，颜色写成 `:root` 变量，深色模式同时跟随系统和手动切换，手机宽度两侧 16px、不横向滚动。页面可以只从 `<title>` 开始写，发布时自动套上外壳。新增 `check`（离线检查桌面和手机版式、标题、背景、深色写法）、`edits`（只改文件片段再发布）、`description` 和 `icon`；同目录引用的样式、脚本、图片自动内联成一个页面。不发布冒充真人或机构、伪造记录、骗取账号或支付信息的页面，别人的文件必须读完才发布。Markdown 发布、模板、信息图和精修照旧保留，三个模板和信息图也改成中文字体、三态深色和 16px 边距。
- **Grok 生图生视频对齐官方文档。** `generate_image` 新增 `input_image`，可以改一张图（工作区图片、https 链接或 data URI，走 `/images/edits`，只在 Grok 渠道可用）。`generate_video` 的参考图上限按模型区分：`grok-imagine-video-1.5` 最多 14 张，`grok-imagine-video` 最多 7 张；比例新增 `21:9`、`5:2`。编辑视频只发官方接受的字段（不再带时长、比例、分辨率）；续写视频的时长是新增部分，2–10 秒、默认 6 秒；编辑和续写都按官方文档使用 `grok-imagine-video`。以上均经 sub2api 网关真实生成验证（2k、21:9、改图、1080p、参考图加尾帧加配音、编辑、续写）。
- **手机连着时，电脑上的对话不再闪。** 手机发来消息、或改了权限模式时，全屏界面原来会先退回普通终端再重新进入，中间露出一帧逐行输出的旧内容。现在接下来要跑的是普通对话或只是重画底栏时，保持在全屏里原地刷新；只有斜杠命令、Bash 命令这类要在普通终端输出的，才照旧切出去。
- **手机上的「完成」行和终端一样。** 每轮结束时，Remote Control 把终端显示的那一行（`✻ Worked for 12s · done 22:49`）随 `result` 一起发给手机（`turn_line`），手机原样显示，用时、完成时刻、动词都和电脑一致；终端关了用时显示时也不发。
- **公司名不再写错。** 身份介绍里加上中文全称「北京涌智星河科技有限公司」，并要求按原样书写；原来只给英文全称，模型用中文回答时会把 YongZhi 自己翻成「永智」。
- **手机控制。** 新增 `/remote-control-sessions`（`/rcs`）：列出这台电脑所有远程会话（`/rc`、`/rcl`、手机新建的）和连着的手机，可以断开或结束单个会话、显示二维码、断开某台手机并删掉它的 SSH 密钥；`hipmmcode remote-control --list` 打印同一份列表，`--disable`、`--enable` 整机开关。手机发来的斜杠命令不会在电脑上弹面板卡住：用量、状态、上下文以文字回到手机，只对电脑终端有意义的命令会说明原因。手机可以发图片和 PDF（作为这一轮的附件），用 `@` 补全会话目录里的文件，查看改动（diff）。手机还能浏览、打开会话目录里的文件（`~/.ssh` 这类敏感文件不给读），也能接着电脑上保存的对话继续（在那个会话的 tmux 里以 `--resume` 启动）。从手机新建的会话不会再卡在“是否信任此文件夹”的提示上。`/rcs` 主列表只列开着远程的会话，没开的收在「Terminals with Remote Control off (N)」里，打字就能按标题或目录找到某个终端，直接给它打开 `/rcl` 或 `/rc`（它在当前这一轮结束后连上）。命令行用 `hipmmcode remote-control --list --all` 列出全部终端，`--start <pid>` 打开（加 `--platform` 为 `/rc`）。列表很长时可以滚动。开 `/rc`、`/rcl` 之前说过的话会一起同步到手机。提问前面拼了记忆时，手机发的消息不再显示两次。手机连上、断开或重连时，电脑终端只原地刷新右下角，不再整屏闪一下。手机打开的终端和手机新建的会话用 24 位真彩色，配色和电脑上一致。
- **斜杠菜单和 MCP。** 模糊搜索排序一致。MCP 支持进度、表单问答、列表刷新、资源模板和参数补全。
- **权限。** `permissions.blockWritesOutsideWorkingDirectories` 打开后，任何模式下 Write、Edit、NotebookEdit 都不能写工作目录之外。被规则拒绝的调用显示 `Not run · permission denied` 和原因。
- **命令超时。** 命令到了超时时间转到后台继续跑，带上已有输出。
- **压缩。** 回复里缺少摘要时先再要一次。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.1`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。16 件上传集在 `dist/upload-v1.3.1/`。GitHub Latest 在发布前仍是 v1.2.3。

# HiPMMCode v1.3.0 更新总结

全屏终端补上了上一版没有的面板和会话操作。用斜杠菜单打开，不用退出全屏。

- **会话。** 恢复、回退、导入、导出都留在终端里。重启后回到同一个会话。
- **审阅和设置。** 代码审阅、差异、模型、推理强度、主题、钩子、记忆和权限各有自己的面板。
- **智能体。** 底栏列出队友，智能体树显示谁在工作。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.3.0`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。16 件上传集在 `dist/upload-v1.3.0/`。GitHub Latest 在发布前仍是 v1.2.3。

# HiPMMCode v1.2.3 更新总结

Windows 里 Ctrl+V 能贴图片。滑选一段文字并松开后，这段文字进入剪贴板，再按 Ctrl+V 就能贴出来。带中文的 PowerShell 脚本不再被读成乱码。

- **图片和文字都用 Ctrl+V。** 在 PowerShell 或 Windows Terminal 里，剪贴板是图片时插入 `[Image #N]`。只有文字时仍是贴文字。
- **滑选即复制。** 在对话里按住鼠标滑过文字，松开后底部显示已复制。Ctrl+V 贴出的就是刚选中的内容。
- **PowerShell 中文脚本。** 含中文的 `.ps1` 按 UTF-8 BOM 保存。Windows PowerShell 5.1 按 Unicode 读取，不再把引号和管道拆坏。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名，公证已接受，独立二进制未装订）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.2.3`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。16 件上传集在 `dist/upload-v1.2.3/`。

# HiPMMCode v1.2.2 更新总结

回复还在朗读时，底栏继续显示暂停和停止。灰色的下一句建议不再把它们盖住。

- **语音控制一直在。** `/voice talk` 和 `/voice speak` 在整段播放期间保留 `Pause` 和 `Stop`。声音结束后，建议提示才回到这一行。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名，本次未公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.2.2`。GitHub Latest 在发布前仍是 v1.2.1。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。

# HiPMMCode v1.2.1 更新总结

提问之后不再叠出两行 `Continuing…` 和两行空输入提示。中文回复不再把一个宽字单独放到下一行。

- **状态只留一行。** 100 毫秒刷新重画整帧，不再往记住的那一行补写 `Continuing…`。空输入提示始终一行。
- **中文折行。** 助手正文只折一次。`可`、`严`、`湾，` 不会被拆成单独一行。用户灰条在右边缘留出两列。

**平台：** macOS（Apple Silicon / Intel / universal，Developer ID 签名，本次未公证）、Linux（x64 / arm64，musl 静态）、Windows（x64，未签名）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.2.1`。桌面版独立版本，不要把 `desktop-v*` 设为 GitHub Latest。

# HiPMMCode v1.2.0 更新总结

全屏底部不再留下冻住的第二行 `Continuing…`。GitHub API 没有回应时，`hipmmcode update` 仍能找到最新命令行版本。

- **只留一行状态。** 提问或离开计划模式把转圈那一行挪走后，100 毫秒刷新不再往旧行写 `Continuing…`。
- **API 限流时仍能更新。** latest 接口失败后跟随 `releases/latest`，只接受 `vX.Y.Z`，忽略 `desktop-v*`。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.2.0`。桌面版独立版本。本地 16 件上传集在打包完成后位于 `dist/upload-v1.2.0/`。未要求前不要 `gh release` 或 git push。

# HiPMMCode v1.1.6 更新总结

Grok 推理菜单和官方客户端一致。Windows 上读写编辑不再因为路径写法被拒绝。生成过程中蓝色状态一直在。单击真实文件路径即可打开。

- **Grok 推理档。** 未手动选择时，所有 Grok 渠道默认 `high`。`/effort max` 和 `ultra` 收到 `xhigh`。菜单是 Extended（`xhigh`）、Heavy（`high`）、Balanced（`medium`）、Faster（`low`）。
- **Windows 文件工具。** Read、Write、Edit，以及笔记本、补丁、语音和视频，把 `\\?\C:\…` 和 `C:\…` 看成同一个文件。存放 API key 的 `config.json` 仍然不可读。技能目录不再显示 `\\?\` 前缀。
- **生成状态。** 整轮生成期间蓝色状态一直显示，并随当前步骤变成 Thinking、Continuing 或正在跑的工具。正文写出第一句后不再消失。
- **单击打开。** 真实存在的文件单击即打开，包括当前目录、桌面或下载里的 `目录/index.html`。
- **报错与控制台。** 供应商 HTTP 失败不带主机、IP 和端口。Write / Edit 结束后收成几行预览。从图形程序启动的 PowerShell 不再弹出终端。列出桌面窗口不再依赖 Codex 的 sky 通道。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.6`。桌面版独立版本。

# HiPMMCode v1.1.5 更新总结

Windows 命令直接交给本机的壳。macOS 和 Linux 的日常 Bash 不再多问一轮模型。生成结束后，输入栏可以出现灰色的下一句预测。

- **Windows。** PowerShell 原样传给 `-Command`，不再套 `[ScriptBlock]::Create`。自动模式不再为每条 PowerShell 先问一次 `grok-4.7`。
- **macOS / Linux。** `cargo build`、`git commit` 这类日常命令直接执行。`rm -rf /`、`curl | sh`、`git reset --hard` 和计划模式仍走原来的检查。
- **界面。** 吐字时工具留在调用位置，不再整组堆在最下面。正文写完后底部不再留着 `Thinking…`。`grok-4.7` 上下文按 500k 显示。最高推理档在状态栏显示为 `(xhigh)`，不再显示 `max`。
- **Prompt suggestions。** 一轮正常结束、输入栏为空、后面没有排队时，预测下一句并用灰色显示。Tab 或右方向键填入。请求不带 temperature、输出上限和推理档。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.5`。桌面版独立版本。

# HiPMMCode v1.1.4 更新总结

生成时，重复的工具调用收成一行；全屏只重画有变化的行。

- **重复工具收起。** 同一类连续调用（搜索、读取、列表、命令、MCP，以及其他一行能写完的重复）显示成 `Calling {name} ×N`，用 ctrl+o 或点击展开。单独一次仍是卡片。报错，以及写入、编辑、提问这些要看结果的卡片，保持展开。
- **吐字不再整屏重画。** 直播画面只发送变化的行，不再每个字都把整个终端重画一遍。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.4`。桌面版独立版本。

# HiPMMCode v1.1.3 更新总结

斜杠命令留在全屏界面。`/resume` 会切到你选中的那个会话。

- **全屏。** `/resume`、`/model` 以及其他斜杠命令不再掉回主屏幕，也不会把对话再打印一遍。只有 `/editor` 会离开全屏。
- **恢复后的标题。** 选中会话后，输入框标题变成该会话的名字，包括自动起的标题。上一会话的工具计数会清掉。
- **Grok 模型列表。** 内置回退列表包含 `grok-4.7`、`grok-4.7-fast`、`grok-4.7-build-fast`。套餐登录如果服务端没给模型列表，默认模型是 `grok-4.7`。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.3`。桌面版独立版本。

# HiPMMCode v1.1.2 更新总结

macOS 内置麦克风、`/voice setup`，中文 `file:` 路径不再崩溃。

- **内置录音。** 新 Mac 不必先装 SoX。`/voice talk` 用系统麦克风（`cpal`），16 kHz 单声道 WAV。
- **`/voice setup`。** 诊断麦和播放器；确认后安装。缺硬件时 `/voice talk` 也会问要不要装。
- **TTS 播放。** 按 `PATH` 找 `ffplay` / `mpv` / `afplay`。播失败会尝试补装再试。
- **中文文件链接。** `卡通换头_15s.mp4` 这类 basename 不再 panic。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.2`。桌面版独立版本。

# HiPMMCode v1.1.1 更新总结

`/status` 显示当前 `/rename` 名称、Grok 同款鼠标点选、平台用量按积分展示。

- **会话名。** `/rename` 立刻写入内存标题。`/status` 的 Session name 在第一次自动保存前也会显示。
- **鼠标。** 输入框点击定位、拖选复制；对话区拖选复制并贴边滚动。斜杠选择器残留 Enter 不再连打确认。
- **平台用量。** `/usage` 显示剩余 **积分**。会员色只上平台 Grok 渠道。`/status` 对平台渠道隐藏 Base URL。
- **视频静帧。** `GenerateVideo` 可用上一张图、粘贴图或本地 JPEG/PNG/WebP。
- **听写语言。** `/voice lang` 是 STT 口语提示，不是翻译。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.1`。桌面版独立版本。

# HiPMMCode v1.1.0 更新总结

平台会员（普惠 / 高级 / 尊享）、Grok 检索对齐 Grok CLI，引用默认关闭。

- **平台套餐。** `/login` 绑定 `inclusive-grok` / `premium-grok` / `vip-grok`。`/logout` 只解绑套餐。语音与 `/tts` `/voice` 跟套餐走；官方多媒体需尊享且当前对话在 OAuth。
- **Grok 检索。** Responses 服务端 `web_search`（搜+浏览），不再跟一轮失败的 WebFetch。`/sources` 管文末链接，`/cite` 管 `[1]` `[2]`，**默认都关**。裸命令打开选择器。
- **欢迎页与底栏。** `email · VIP`（或 Inclusive / Premium / None）。会员色只上平台渠道，不上 `xai-oauth`。
- **Grok 视频。** 官方图生视频与参考生视频（参考最多 7 张；参考模式最高 720p）。
- **斜杠选择器。** 裸 `/vim` `/compat` `/pet` `/brief` `/focus` `/pause-memory` `/advisor` 等 ↑↓ + 回车；`on`/`off` 仍可用。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.1.0`。桌面版独立版本。

# HiPMMCode v1.0.10 更新总结

窄终端里 Thinking 不再闪出两行；macOS 二进制 Developer ID 签名并公证。

- **Thinking 双行。** 空输入框的长占位符按列宽换行（和打字时同一套 wrap），100ms 的 spinner 刷新不会在旧行再打一颗星。空闲输入框同样处理。底栏过长时截断，不再把占位符残字混进状态行。
- **macOS 签名公证。** `darwin-arm64` / `darwin-x64` / `darwin-universal` 的 `hipmmcode` 用 Developer ID Application 加 hardened runtime 签名，并提交 Apple 公证。独立 Mach-O 不能像 `.app` 那样 staple；Gatekeeper 联网核验票据。Linux / Windows 包不签 Apple 证书。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.10`。桌面版独立版本。

# HiPMMCode v1.0.9 更新总结

Grok 回复播报、斜杠命令幽灵提醒，以及能真正打开图片的 Command+点击。

- **回复播报。** `/voice talk` / `/voice speak` 把 Grok TTS 直接灌进扬声器，不落盘。默认速度 **1.2**。`/tts speed slow|normal|fast` 或 `0.7–1.5`。播放条：暂停 / 继续 / 停止（`p` / `s`）。
- **幽灵提醒。** 输入 `/tts` 淡显 `[voice|speed]`；空命令打开的选择器页脚同样给出空格后参数。
- **Command+点击路径。** `路径：/Users/…/photo.jpg` 会先剥掉中文标签再打开真实文件。
- **Grok 多媒体**（视频 / TTS / STT / Realtime）随本构建带上，见下方 v1.0.8。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.9`。桌面版独立版本。

# HiPMMCode v1.0.8 更新总结

Grok 视频 / TTS / STT / Realtime：OAuth 与第三方 `XAI_BASE_URL` 中转共用同一套接口。

- **视频。** `GenerateVideo` 在 `xai` / `xai-oauth` 上调用 `POST /videos/generations`，轮询 `GET /videos/{id}`。默认 `grok-imagine-video-1.5`。千问 Token Plan 路径不变。
- **TTS。** `GenerateSpeech` 在 Grok 上 `POST /tts`（默认 `eve`）。`/tts` 选音色（先中文后英文，A–Z）。`/voice talk` / `/voice speak` 把回复直接播报、不落盘。官方 TTS 只选音色，没有 chat 模型。千问 WebSocket TTS 不变。
- **STT。** 新工具 `TranscribeAudio`：`POST /stt` 转写工作区音频文件，不是麦克风流。
- **Realtime。** 新工具 `RealtimeVoice`：`WS /realtime` 文本进、返回转写。TUI 不做双向语音对讲。
- **配置。** 官方 SuperGrok：`hipmmcode model xai-oauth`。中转：`export XAI_BASE_URL=…` 与 `export XAI_API_KEY=…`，渠道 `xai`。不要用 `GROK_MODELS_BASE_URL`。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.8`。桌面版独立版本。

# HiPMMCode v1.0.7 更新总结

DeepSeek V4.1 Flash 原生识图，不再绕行 vision-exp。启动屏换成点阵 H。

- **目录。** `deepseek` / `deepseek-anthropic` 建议 `deepseek-flash`（👁）和 `deepseek-v4-pro`。旧名 `deepseek-v4-flash`、`deepseek-v4-flash-vision-exp` 仍能打通（接口落到 Flash），但不进选择器。
- **贴图走当前模型。** `deepseek-flash` 自己看图，不再把这一轮改写到 vision SKU。`deepseek-v4-pro` 不接受图片。
- **简称。** `flash` / `vision` / `chat` → `deepseek-flash`；`pro` / `v4` → `deepseek-v4-pro`。
- **启动标识。** 左侧点阵 H，右侧粗体 `iPMM` 加浅色 `Code`。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.7`。桌面版独立版本。

# HiPMMCode v1.0.6 更新总结

macOS 终端里 Ctrl+V 可以贴图。

- **Ctrl+V 粘贴截图。** Terminal.app / iTerm2 在剪贴板是图片时会吞掉 Cmd+V，应用收不到粘贴事件。空闲输入框、回合中编辑和行编辑现在都响应 **Ctrl+V**：有图则插入 `[Image #N]`，有文字则照常粘贴。VS Code / Cursor 里 Cmd+V 仍然可用。Ctrl+C 还是中断，不是复制。
- **`/paste` 仍可用**，作为个别宿主仍丢键时的兜底。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.6`。桌面版独立版本。

# HiPMMCode v1.0.5 更新总结

DeepSeek 识图走 Files API；LM Studio 本地模型可跑完整工具循环。

- **JSON 很小，图还是图。** 先 `POST /files` 上传图像素，聊天请求只带 `{type: "file", file_id}`。模型仍按图看。文件引用合计可以到 128 MiB。Files 不可用时压成 JPEG 内联（20 MiB / 48 MiB 请求体帽）。
- **`deepseek-anthropic`。** Messages 不接受 `file_id`，识图轮改走 Chat Completions + Files。Flash/Pro 贴图仍只在这一轮走 vision-exp，输入框不再打印绕行说明。
- **LM Studio。** 粘贴 `http://host:1234` 会自动补 `/v1`；工具 schema 补上 `properties`，不再 HTTP 400。本地预填充等到 10 分钟、出字后空闲 5 分钟，HTTP 空闲读 10 分钟，避免预填充到一半被掐断重来。
- **Auto + 只读 MCP。** `kb_status` / `kb_search` 等只读 MCP 不再走分类器。Bash/Write 在本地单模型上仍可能被 Auto 拦住（分类器与主对话抢同一路推理）。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.5`。桌面版独立版本。

# HiPMMCode v1.0.4 更新总结

DeepSeek 识图：三个官方 SKU；Flash/Pro 贴图只在这一轮走 vision-exp，会话模型不变。

- **官方目录。** `deepseek` / `deepseek-anthropic` 建议 `deepseek-v4-flash`、`deepseek-v4-pro`、`deepseek-v4-flash-vision-exp`。去掉 `pro[1m]`。
- **三条线识图。** Chat Completions `image_url`、Anthropic `image`+`source.base64`、Responses `input_image`。仅 vision SKU 接受图片。
- **一轮绕行。** 当前是 Flash/Pro 且本轮带图时，整轮发到 `deepseek-v4-flash-vision-exp`；下一轮纯文本仍回原模型。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.4`。桌面版独立标签：`desktop-v1.0.4`。

# HiPMMCode v1.0.3 更新总结

## TUI 转录与健壮性修复

- **追加消息保留图片占位符。** 回合中排队消息发送后，气泡保留 `[Image #N]` / `[Pasted text #N]`，不再显示 `[image: clipboard]` 原文。
- **注入气泡分隔。** 追加消息被消费后，AI 回复独立成块，不再紧贴用户消息。
- **回合屏必定拆除。** 拆除动作前移到所有回合后 await 之前；引擎/簿记挂起不再让旧回合的 running 工具行永久闪烁。
- **快照门加固。** tokenless Edit/Write 绑定最近 Read；mismatch 报错附正确 token；`~` 前缀改写容忍（纯字符串层），`./` 与符号链接别名仍拒绝。
- **手动 /compact 后自动压缩重新武装。** 成功的手动压缩复位连续失败断路器。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.3`。桌面版独立标签：`desktop-v1.0.4`（内置本版本核心）。

# HiPMMCode v1.0.2 更新总结

## Turbo 极速档与计划拒写

- **`/turbo` 运行时档。** 与权限模式正交。进入 turbo 就是 Auto，跳过分类器；高风险工具仍走审批卡。`/fast` 仍只切渠道，`/effort max` 可用。
- **极简请求面。** 发出去的是短系统提示，只保留核心工具和已连接的 `mcp__*` schema。技能与其余工具经 `ToolSearch` 再加载。对话历史不变。
- **计划拒写显示为错误。** 受保护计划的 `Write`/`Edit` 返回 `Refusing to…` 时是红色错误，不再刷成绿色“已写入”。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.2`。桌面版独立标签：`desktop-v1.0.4`（内置本版本核心）。

# HiPMMCode v1.0.1 更新总结

## 跨会话、中途取消与 Auto 确认

- **本机跨会话。** `@会话名`、`SendMessage` / `ListPeers` 走本机 UDS；`/peer list|accept|refuse`；`crossSessionInbound` 与 `dialogExpiry`（默认 5 分钟）。不实现跨机器 `bridge:`。
- **Fork 子代理。** `subagent_type: "fork"` 继承父对话；print/SDK 默认关。
- **Esc / Send now 保留已生成内容。** 打断当前轮时把半段助手回复写入历史，再发送排队消息。
- **Auto 认 AskUserQuestion 答案。** 点名后的软拦截可自动执行；硬拦截仍拒绝。
- **GitLab token 脱敏** 与 **`HIPMMCODE_WEBFETCH_CACHE_TTL_MS`**（默认 15 分钟）。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请用 `SHA256SUMS` 校验。公开仓 tag：`v1.0.1`。

# HiPMMCode v1.0.0 更新总结

## Codex Computer Use 本机兼容

- **复用已安装的 Codex 能力。** HiPMMCode 可自动发现本机 Codex 中最新、已启用的 `computer-use` 插件，校验本地 Codex CLI 与 `node_repl` 运行时，并通过隔离的 app-server 暴露固定 typed Computer Use 工具；Codex、插件和原生服务都不会被复制到 HiPMMCode 二进制或发布包中。
- **`/computer-use` 交互开关。** 裸命令使用方向键选择“开启 / 关闭 / 查看状态”，回车确认、Esc 取消；`/computer-use on|off|status` 提供可脚本化的直接形式。开关保存成功后，当前会话会立即重建 Skills、MCP 工具、补全与系统提示，无需重启。
- **默认关闭且 fail-closed。** Codex 内已启用插件不等于授权 HiPMMCode 启动它；独立开关默认为关，`--safe-mode` / `--bare` 也会禁用。辅助 app-server 清空环境后只保留平台必需的固定白名单与 `CODEX_HOME`，禁用其他 MCP 服务和托管 Apps，原始 `node_repl` 工具不会进入模型工具目录。
- **原生桌面授权保持独立。** macOS 与 Windows 上的桌面授权和系统“Stop Using HiPMMCode”控制仍由外部 Codex Computer Use 服务负责，插件发现不会被当成原生授权；Linux 不会假报可用。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

# HiPMMCode v0.17.2 更新总结

## Codex / 会员渠道 Responses 兼容性

- **请求参数与 Codex 后端对齐。** `openai-codex` 与会员渠道现在会省略 ChatGPT Codex Responses 后端不支持的 `temperature` 和 `stop` 参数，并保留已有的 `max_output_tokens` 兼容门控，避免隐藏分类器请求被 HTTP 400 拒绝。
- **Auto mode 恢复正常。** 安全分类器不再因请求参数不兼容而进入 unavailable 状态并 fail-closed 拦截原本有效的工具调用；v0.17.1 的有界重试继续负责真正的瞬时供应商故障。
- **其他 Responses 端点行为不变。** 兼容门控仅作用于 Codex 后端渠道，标准 OpenAI 兼容端点继续保留原有的采样参数与停止序列行为。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

# HiPMMCode v0.17.1 更新总结

## Auto mode 分类器可靠性

- **stage-2 有界重试。** 两段式 Auto 分类器中，重负载的 stage-2 请求遇到瞬时供应商故障时，现在会在共享分类预算（stage-1 60s + stage-2 120s）的剩余时间内做一次有界重试；剩余不足 10 秒时跳过重试，直接 fail-closed。此前第三方通道的一次亚秒抖动就会让良性命令被报为 "Auto mode denied the `Bash` call"。
- **判定语义不变。** `Unavailable` 仍是 deny + retry、不打开人工权限弹窗；只有 transcript 过长（`TranscriptTooLong`）才回退人工确认。分类器故障期间只读工具照常可用。
- **回归测试。** 新增端到端测试：首次分类器请求瞬时失败后可恢复并正常执行工具；block / unavailable 判定永不打开确认弹窗；both-mode stage-2 恢复路径覆盖有界重试。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

# HiPMMCode v0.17.0 更新总结

## 千问 Token Plan 原生多媒体

- `GenerateImage`、`GenerateVideo`、`GenerateSpeech` 直连 `qwen-token-plan` / `qwen-token-plan-anthropic`，复用同一 `sk-sp-...`，无需安装 Skill，也不会回退到按量付费密钥。
- 生图直接调用百炼多模态 API，并在发起可计费请求前校验模型和尺寸。
- 视频支持 `happyhorse-1.1-t2v` / `i2v` / `r2v`、720P/1080P 与 3–15 秒 MP4；提交前请求确认，私密保存 `task_id`，可恢复轮询/下载而不重复创建付费任务。
- 语音通过官方 WebSocket 调用 `qwen-audio-3.0-tts-plus`，默认 `longanlingxin`，支持 MP3/WAV/Opus/PCM 与韵律、语言、指令参数；完整校验后只写入全新目标。

## Qwen 3.8 推理

- `qwen3.8-max` 默认 `xhigh` 且可 `/effort off`；`qwen3.8-max-preview` 始终思考。
- 思考模式温度最低 `0.6`，工具轮次保留 reasoning。

## 实时流式输出

- `--include-partial-messages` 为 `stream-json` 增加逐 Token 的 `stream_event` / `content_block_delta`，默认关闭以保持现有完整消息协议兼容。
- SDK、无头执行与 ACP 复用同一实时事件路径，文本、思考和工具开始事件可在回合完成前送达。

## 安全与计费

- 多媒体请求先过权限门禁；输出拒绝覆盖任何已有目录项；失败后不盲目重发可能已计费的任务。
- `hipmmcode skill add QianWen-AI/qianwen-ai` 可选安装官方技能包；技能脚本使用普通按量付费 `sk-...`，与 Token Plan 原生工具相互独立。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

# HiPMMCode v0.16.2 更新总结

## 阿里千问 Token Plan 与按量付费

- 新增 `qwen-token-plan`（OpenAI 兼容，`qwen-token-plan-openai` 为别名）和 `qwen-token-plan-anthropic`（Anthropic Messages）两条 Token Plan 路径。
- 按量付费通过 `qwen`（OpenAI 兼容）与 `qwen-anthropic`（Anthropic Messages）接入。
- Token Plan 使用 `QWENCLOUD_TOKEN_PLAN_API_KEY`（兼容 `BAILIAN_TOKEN_PLAN_API_KEY` / `QWEN_TOKEN_PLAN_API_KEY`）；按量付费使用 `DASHSCOPE_API_KEY`（兼容 `QWEN_API_KEY`）。两组凭据严格隔离。
- CLI、无头/SDK 与 ACP 使用一致的内置渠道别名，流式响应保留输入、输出、缓存与推理 Token 明细。
- Windows 安装文档补充当前 PowerShell 会话刷新 `PATH` 的命令。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

**平台：** macOS（Apple Silicon / Intel / universal）、Linux（x64 / arm64，musl 静态）、Windows（x64）。下载后请使用 `SHA256SUMS` 校验。

# HiPMMCode v0.16.1 更新总结

## 本次修复

- 长模型/API Key 配置提示换行后可完整清除并重绘，不再重复刷屏。
- Linux 沙箱正确区分隐藏目录、隐藏文件和不存在的过期路径，部署 `.env` 不再导致 bubblewrap 启动失败。
- 仅有文件遮蔽规则时仍强制启用沙箱，继续保持多租户执行 fail-closed。
- 产品、文档、Artifact 与部署引用统一到 `www.hipmmai.com` 和 `hipmmcode` 命名体系。

---

# HiPMMCode v0.11.0 更新总结

## 🎉 本次更新内容

### ✅ 已完成功能

#### 1. **Artifact 发布增强**

**直接发布 HTML 文件**
```bash
hipmmcode publish --file mypage.html --public --title "我的页面"
```

**模板系统（3种模板）**
- `morning-brief` - 每日简报，统计卡片 + 任务列表
- `plan` - 技术文档，清晰排版 + 代码高亮
- `dataviz` - 数据可视化，数据卡片 + 表格

```bash
hipmmcode publish --file report.md --template morning-brief --public
hipmmcode publish --file design.md --template plan --public
hipmmcode publish --file analytics.md --template dataviz --public
```

#### 2. **Thinking 泄漏修复** ✅

**问题**: Extended thinking 的推理过程（`****Confirming****`）被显示出来

**修复**: 添加 `showThinking` 配置，默认隐藏推理过程

```bash
# 默认行为：thinking 隐藏
hipmmcode chat "你的问题"

# 如需调试，启用 thinking 显示
hipmmcode config set showThinking=true

# 关闭 thinking
hipmmcode config set showThinking=false
```

#### 3. **命令增强**

新增参数：
- `--file PATH` - 指定要发布的文件（HTML 或 Markdown）
- `--template NAME` - 使用模板（morning-brief | plan | dataviz）

```bash
# 完整命令示例
hipmmcode publish \
  --file report.md \
  --template morning-brief \
  --public \
  --discoverable \
  --title "2025年度工作简报"
```

### ⚠️ 待解决问题

#### 模型路由错误

**问题描述**: GPT-5.6 被错误路由到 `http://159.195.15.175:8080` (Anthropic 渠道)，而不是 `openai-codex`

**临时解决方案**:
```bash
# 方法 1: 显式指定 provider
hipmmcode chat --provider openai-codex "你的问题"

# 方法 2: 使用其他 GPT 渠道
hipmmcode config set defaultProvider=gpt-proxy-native
```

**需要的调试信息**:
```bash
# 运行以下命令收集日志
RUST_LOG=sc_providers=debug hipmmcode chat '测试' 2>&1 | tee routing-debug.log

# 查看可用模型
hipmmcode model list --provider openai-codex

# 运行诊断脚本
bash debug-routing.sh
```

---

## 📁 新增文件

### 模板文件
- `crates/sc-ui/templates/morning-brief.html` - 每日简报模板
- `crates/sc-ui/templates/plan.html` - 技术文档模板
- `crates/sc-ui/templates/dataviz.html` - 数据可视化模板

### 模块文件
- `crates/sc-ui/src/artifact_templates.rs` - 模板渲染引擎

### 测试文件
- `test-artifact.html` - HTML 示例
- `test-morning-brief.md` - Markdown 示例
- `test-model-routing.sh` - 路由诊断脚本
- `debug-routing.sh` - 深度调试脚本

### 文档
- `ARTIFACT_FEATURES.md` - 功能详细说明
- `ARTIFACT_USAGE.md` - 使用指南
- `BUG_FIXES.md` - 问题修复报告
- `RELEASE_NOTES.md` - 本文档

---

## 🔧 代码修改

### 核心修改
1. `sc-core/src/config.rs` - 添加 `show_thinking` 配置项
2. `sc-ui/src/repl.rs` - 修改 thinking 显示逻辑，集成模板系统
3. `sc-ui/src/commands/mod.rs` - 添加 `--file` 和 `--template` 参数
4. `sc-ui/src/lib.rs` - 注册 `artifact_templates` 模块

### 功能增强
- HTML 文件自动检测（`.html` / `.htm`）
- Markdown 自动转换（`.md` / `.markdown`）
- 模板变量自动填充（`{{TITLE}}`, `{{DATE}}`, `{{CONTENT}}`）
- Mermaid 图表支持（在所有模板中）

---

## 🚀 快速开始

### 安装新版本
```bash
# 已自动安装到 ~/.cargo/bin/hipmmcode
hipmmcode --version  # 应显示 0.11.0
```

### 测试新功能

#### 1. 测试 Thinking 修复
```bash
# 默认：thinking 隐藏
hipmmcode chat "写一个排序算法"

# 看不到 ∴ Thinking… 内容 ✅
```

#### 2. 测试 HTML 发布
```bash
hipmmcode publish --file test-artifact.html --public --title "HiPMMCode 介绍"
# 获得分享链接
```

#### 3. 测试模板系统
```bash
# Morning Brief 模板
hipmmcode publish \
  --file test-morning-brief.md \
  --template morning-brief \
  --public \
  --title "今日工作简报"

# Plan 模板
echo "# 系统设计

## 架构
采用微服务架构...

## 技术栈
- Rust
- PostgreSQL" > design.md

hipmmcode publish --file design.md --template plan --public
```

---

## 📊 性能与兼容性

### 编译信息
- **编译时间**: ~2分钟（release 模式）
- **二进制大小**: ~50MB
- **平台**: macOS (darwin)
- **警告数**: 3个（不影响功能）

### 兼容性
- ✅ 向后兼容旧版配置
- ✅ 保持现有命令行为
- ✅ 新功能通过可选参数启用
- ✅ 默认行为更加合理（thinking 隐藏）

---

## 🎨 模板预览

### Morning Brief
- 统计卡片布局
- 彩色任务列表
- 响应式设计
- 自动深色模式

### Plan
- 专业文档排版
- 代码语法高亮
- 章节目录导航
- 清晰的层级结构

### DataViz
- 数据卡片展示
- 表格优化显示
- 渐变色彩主题
- 鼠标悬停效果

---

## 📝 使用建议

### 最佳实践

1. **日常简报**
```bash
# 每天结束时发布工作总结
hipmmcode publish --file daily-$(date +%Y%m%d).md --template morning-brief --public
```

2. **技术文档**
```bash
# 设计文档、RFC
hipmmcode publish --file RFC-001.md --template plan --public
```

3. **数据报告**
```bash
# 分析报告、指标展示
hipmmcode publish --file metrics.md --template dataviz --public
```

### 配置建议
```json
{
  "showThinking": false,
  "artifactHost": {
    "origin": "https://www.hipmmai.com",
    "apiKey": "your-api-key",
    "public": false
  }
}
```

---

## 🐛 已知问题

1. **模型路由错误** - GPT 模型可能被路由到错误渠道
   - 临时方案：使用 `--provider openai-codex`
   
2. **警告信息** - 编译时有 3 个警告
   - 不影响功能，可忽略

---

## 📞 反馈与支持

### 问题报告
如遇到问题，请提供：
1. 完整的命令行输入
2. 错误截图
3. `hipmmcode doctor` 输出
4. 日志文件（如有）

### 调试工具
```bash
# 路由问题诊断
bash test-model-routing.sh
bash debug-routing.sh

# 详细日志
RUST_LOG=debug hipmmcode chat "测试" 2>&1 | tee debug.log
```

---

## 🎯 下一步计划

1. ✅ 修复 thinking 泄漏 - 已完成
2. 🔄 修复模型路由问题 - 调查中
3. 📝 添加更多模板 - 计划中
4. 🎨 模板自定义功能 - 未来版本

---

## 📚 相关文档

- [功能详解](./ARTIFACT_FEATURES.md) - 详细功能说明
- [使用指南](./ARTIFACT_USAGE.md) - 完整使用教程
- [问题修复](./BUG_FIXES.md) - 技术细节和修复过程

---

**版本**: v0.11.0  
**发布日期**: 2025-01-19  
**开发者**: HiPMMCode Team  
**协助**: Claude (Kiro)

🌟 感谢使用 HiPMMCode！
