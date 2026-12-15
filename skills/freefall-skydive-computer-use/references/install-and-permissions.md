# 安装与权限（macOS 14+）

## 一次性安装

```bash
git clone https://github.com/walidboulanouar/freefall
cd freefall
make app          # 建 .venv + Freefall.app
open app/build/Freefall.app
```

- 只要 CLI：`make brain-only`（`freefall` 在 `.venv/bin/`）。
- 需要 `xcode-select --install` 的命令行工具即可，不需要完整 Xcode。
- Python 3.11+ 或 uv。

## 三项系统权限（缺一不可）

1. **屏幕录制**（Screen Recording）— Freefall 要读屏幕画面。
2. **辅助功能**（Accessibility）— 要移动鼠标 / 点按钮。
3. **输入监控**（Input Monitoring）— 要监听 Esc / 键盘以停车。

`make doctor` 会逐项打印状态和「去哪开」的 System Settings 路径。
**首次给权限后要按提示重启对应终端 / App**，否则不生效。

## 第一次跑

```bash
make demo      # 脚本化 dry-run：不用 key 不联网不点任何东西
make doctor    # 体检：权限 / key / 模型 / 缺什么怎么修
```

## 模型 key（任选其一）

```bash
export OPENROUTER_API_KEY=...    # 一个 key 可用很多模型
export OPENAI_API_KEY=...
export ANTHROPIC_API_KEY=...
export GEMINI_API_KEY=...
```

也可以用 `chatgpt:`（ChatGPT 套餐，无 API key，走 `codex login` 的 Codex CLI，锁死为只返回命令行的单工具、只读、临时）。

本地模型：`ollama:<model>` / `lmstudio:<model>` / `vllm:<model>` / `openai-compatible:<model>`。

> 不要把 key 贴进对话；App 里会存进登录 Keychain。
