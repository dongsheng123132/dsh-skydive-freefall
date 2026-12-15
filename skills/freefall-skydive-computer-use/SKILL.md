---
name: "freefall-skydive-computer-use"
description: "Skydive 式电脑操作（Freefall，MIT 开源）：在 macOS 上让 AI 看屏幕、点按钮、打字（语音或文字）；安装→doctor→dry-run→live，MCP 接 DSH（@deepseek-ai/dsh-mcp-client）或 Claude Code / Codex；含安全红线（Esc×2 急停、付款删除确认、密码不读）与验收清单。Use when the user wants Skydive-style computer use, an open-source Skydive alternative, Freefall, voice-controlled desktop automation, or MCP screen control."
version: "1.0.0"
---

# Skydive 式电脑操作 · Freefall

**一句话**：用 MIT 开源的 **Freefall**（自称 "The #1 open-source alternative to OpenAI Skydive"）在 macOS 上做「说一句话 / 打一行字 → AI 看屏幕、移鼠标、点击、打字」的电脑操作；并可通过 MCP 接进 WorkBuddy / Claude Code / Codex。

> 归属声明：Freefall 是 **walidboulanouar** 的 MIT 开源项目（github.com/walidboulanouar/freefall）。本技能是独立的安装/上手/接入指南，不是官方发行版，与 OpenAI 无关；「Skydive」是 OpenAI 的产品名，这里只作类比。

## 什么时候用

- 用户想试「Skydive 式」语音/屏幕电脑操作（Mac）。
- 用户说「让 AI 自己看屏幕 / 点按钮 / 操作我的 Mac」。
- 用户想用 MCP 把「看屏幕 + 鼠标键盘执行」接进 WorkBuddy / Claude Code / Codex。
- 用户说「Skydive 太贵 / 国内用不了 / 要开源替代」。

## 前置条件（先检查，缺哪补哪）

| 项 | 要求 | 检查 |
|---|---|---|
| 系统 | macOS 14+ | `sw_vers -productVersion` |
| 命令行工具 | `xcode-select --install`（无需 Xcode） | `xcode-select -p` |
| Python | 3.11+ 或 uv | `python3 --version` |
| 模型 key | OpenRouter / OpenAI / Anthropic / Gemini 任一，或本地 Ollama；也可 `chatgpt:` 走 Codex CLI 已登录的 ChatGPT 套餐（无 API key） | `echo $OPENROUTER_API_KEY`（只查有没有，不打印值） |
| 系统权限 | 屏幕录制、辅助功能、输入监控 | `make doctor` 会逐项告诉你缺哪个、去哪开 |

## 步骤

### 0. 只读体检环境
```bash
sw_vers -productVersion
xcode-select -p || xcode-select --install
python3 --version || uv --version
```

### 1. 安装（约 60 秒）
```bash
git clone https://github.com/walidboulanouar/freefall
cd freefall
make app        # Python brain + .venv + Freefall.app
open app/build/Freefall.app
```
只想要命令行：`make brain-only`。装完后 `freefall` 在 `.venv/bin/` 里。

### 2. 体检 + 演示
```bash
make doctor     # 权限 / key / 模型 / 缺什么怎么修
make demo       # 脚本化 dry-run：不用 key、不联网、不点任何东西
```

### 3. 先 dry-run，再 live（红线）
```bash
export OPENROUTER_API_KEY=...               # 只填有权限的 key；不要贴进对话
freefall run --dry-run --text "search for Jev in the browser" \
  --provider openrouter:anthropic/claude-haiku-5.5 --decider openai:gpt-6-luna
# 看输出是你要的，再 live：
freefall run --live --text "..." --provider ... --decider ...
```
- `--live` 会先要求确认；**Esc 两次（1 秒内）随时停**；动鼠标/键盘会暂停。
- 常用 provider：`openai:<model>`、`anthropic:<model>`、`gemini:<model>`、`openrouter:<model id>`、`ollama:<model>`、`chatgpt:`（ChatGPT 套餐，无 key）。

### 4. 语音
```bash
freefall run --voice --provider gemini:gemini-3.1-flash-lite
freefall run --voice-file hello.wav --provider ...
```
App 里按住 ⌃Space 说话（push to talk）。

### 5. 接进 WorkBuddy / 其它 agent（MCP）
```bash
freefall mcp          # stdio，本地
# HTTP 方式（本地回环 + bearer token）：
FREEFALL_MCP_TOKEN=$(openssl rand -hex 32) freefall mcp --http 127.0.0.1:8766
# 之后 POST http://127.0.0.1:8766/mcp ，带 Authorization: Bearer <token>
```
- **WorkBuddy**：在「连接器 / MCP」入口添加一个本地 MCP server（command: `freefall`，args: `["mcp"]`；找不到命令就填 `command -v freefall` 的绝对路径）。若这个版本没有自定义 MCP 入口，直接在终端用 `freefall` CLI（同一个 brain、同一套安全闸门），把结果贴回对话即可。配置片段见 `templates/workbuddy-mcp.json`。
- Claude Code：`claude mcp add freefall -- freefall mcp`
- Codex：`~/.codex/config.toml` 里 `[mcp_servers.freefall]` → `command = "freefall"`、`args = ["mcp"]`

MCP 工具：`freefall_observe`（看屏幕）、`freefall_run_task`（下任务）、`freefall_task_status` / `freefall_tasks`（状态）、`freefall_act`（发命令）、`freefall_point`（指位置）、`freefall_decide`（快速判断）、`freefall_stop`（急停）、`freefall_set_mode`（切换模式）。

### 6. 验收（都打勾才算完）
- [ ] `make doctor` 无红项；
- [ ] `make demo` 通过；
- [ ] 一次 `--dry-run` 只打印命令、不注入任何事件；
- [ ] 一次 `--live` 小任务成功（如 `open Safari`）；
- [ ] MCP 客户端能调到 `freefall_observe`；
- [ ] Esc 两次能停；`freefall_stop` 能停。

## 安全红线（必须遵守）

- **先 dry-run**，看清楚再 `--live`；不要一上来 live。
- 发送消息/邮件、删除、付款、输入密码类操作**必须先确认**；密码与安全输入框的值永不被读取。
- **MCP 只绑 127.0.0.1 + bearer token**；token 别泄露；屏幕图像只给可信客户端。
- 屏幕/语音会发给所选的模型 provider；敏感屏幕请用本地模型（Ollama）或私有模式。
- 急停：Esc 两次（1 秒内），或 `freefall_stop`。

## 常见问题

- `freefall: command not found` → 用 `make app` 后 `.venv/bin/freefall`，或填 `command -v freefall` 的绝对路径。
- `doctor` 报缺权限 → 按它给的 System Settings 路径逐项开启（屏幕录制 / 辅助功能 / 输入监控）。
- 模型 401/不可用 → 检查 key 的环境变量名是否对应 `--provider`；或换另一个 provider。
- App 说找不到 brain → 在 freefall 目录重跑 `make app`。
- Windows / Linux → 暂不支持（macOS 14+）；Windows 有实验性 CLI（上游 issue #63）。


## DSH（DeepSeek Harness）

DSH 用 `@deepseek-ai/dsh-mcp-client` 接 MCP：在 cordis patch 里加一条（模板 `templates/dsh-mcp-patch.yml`，详见 `references/dsh-integration.md`）：

```yaml
- insert:
    - id: freefall-mcp
      name: '@deepseek-ai/dsh-mcp-client'
      config:
        serverName: freefall
        transport: stdio
        command: /abs/path/freefall/.venv/bin/freefall
        args: ["mcp"]
```

`dsh --profile <p> --dump-config | grep -A6 freefall-mcp` 核对 → 重启 DSH。工具名 `freefall_observe` 等。

## 参考


- `references/install-and-permissions.md` — 安装与三项权限细节
- `references/mcp-integration.md` — MCP 接入与工具清单
- `references/safety-and-commands.md` — 安全闸门 + 命令语法 + 即时命令
- `references/troubleshooting.md` — 常见报错
- 上游：github.com/walidboulanouar/freefall （MIT，README / protocol/freefall-protocol.v1.json）
