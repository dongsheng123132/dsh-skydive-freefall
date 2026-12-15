# 常见报错与处理

| 现象 | 处理 |
|---|---|
| `freefall: command not found` | `make app` 后它在 `.venv/bin/freefall`；或 `export PATH="$PWD/.venv/bin:$PATH"`，或 MCP config 用 `command -v freefall` 的绝对路径 |
| `doctor` 报缺权限 | 按它打印的 System Settings 路径开：屏幕录制 / 辅助功能 / 输入监控；开完重启终端/App |
| 模型 401 / 不可用 | key 环境变量名是否对（OPENAI_API_KEY 等）；或换 `--provider`；`chatgpt:` 需已 `codex login` |
| App 找不到 brain | 在 freefall 目录重跑 `make app`，再点 Retry |
| live 不确认/不启动 | `--live` 需要能监听 Esc 两次的权限（输入监控）；检查权限 |
| MCP 401 | HTTP 方式必须带 `Authorization: Bearer $FREEFALL_MCP_TOKEN`（与启动命令同一个 token） |
| MCP 客户端看不到工具 | 确认 command 是绝对路径；先单独跑 `freefall mcp` 看是否报错 |
| 想让屏幕数据不外发 | 用本地模型 `ollama:<model>` 或 lmstudio/vllm；或用私有模式只取一个 App 的窗口 |
| Windows / Linux | 不支持（macOS 14+）；Windows 有实验性未测 CLI（上游 issue #63） |

## 诊断顺序

1. `sw_vers -productVersion` → 14+？
2. `make doctor` → 按输出逐项修
3. `make demo` → 过？
4. `freefall run --dry-run ...` → 输出合理？
5. 再 `--live` 小任务
6. 再 MCP：`freefall mcp`（stdio）或 HTTP 探活
