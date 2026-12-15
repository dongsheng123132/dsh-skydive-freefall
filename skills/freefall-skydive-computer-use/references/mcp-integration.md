# MCP 接入（把 Freefall 给 WorkBuddy 用）

## 两种传输

### stdio（最简）
```bash
freefall mcp
```
客户端配置：`command = "freefall"`，`args = ["mcp"]`。
找不到命令就用 `command -v freefall` 打印的绝对路径（通常在 `freefall/.venv/bin/freefall`）。

### HTTP（本机回环 + bearer token）
```bash
export FREEFALL_MCP_TOKEN=$(openssl rand -hex 32)
freefall mcp --http 127.0.0.1:8766
# 每个请求带: Authorization: Bearer <token>
# 端点: http://127.0.0.1:8766/mcp
```
只绑 `127.0.0.1`。拿到 token 的人可以共用 brain、看到屏幕图像 → 只给可信客户端。

## WorkBuddy 里怎么接

1. 打开 WorkBuddy 的「连接器 / MCP」入口（不同版本叫法略有不同），新增本地 MCP server：
   - command: `freefall`
   - args: `mcp`
   - 若版本支持 HTTP MCP：URL `http://127.0.0.1:8766/mcp` + Bearer token。
2. 若当前 WorkBuddy 版本没有自定义 MCP 入口：直接让 WorkBuddy 在终端里跑 `freefall` CLI（同一个 brain / 安全闸门），把结果贴回对话。
3. 配置片段见 `templates/workbuddy-mcp.json`。

其它客户端：
- Claude Code：`claude mcp add freefall -- freefall mcp`
- Codex (`~/.codex/config.toml`)：
  ```toml
  [mcp_servers.freefall]
  command = "freefall"
  args = ["mcp"]
  ```
- Cursor (`.cursor/mcp.json`)：`{ "mcpServers": { "freefall": { "command": "freefall", "args": ["mcp"] } } }`

## MCP 工具（9 个）

| 工具 | 用途 |
|---|---|
| `freefall_observe` | 看当前屏幕（返回观测/画面摘要） |
| `freefall_run_task` | 下发一个自然语言任务 |
| `freefall_task_status` / `freefall_tasks` | 查任务状态 / 列任务 |
| `freefall_act` | 直接发命令（如 `click 640 380`、`type "hi"`） |
| `freefall_point` | 指目标位置（不点） |
| `freefall_decide` | 让决策模型回答有界问题 |
| `freefall_stop` | 急停 |
| `freefall_set_mode` | 切换模式（dry-run / background / drive / guide） |

> 有 App 连着时 MCP 驱动的是同一个 brain；没有 App 连接时它自己抓屏、只能 dry-run。
