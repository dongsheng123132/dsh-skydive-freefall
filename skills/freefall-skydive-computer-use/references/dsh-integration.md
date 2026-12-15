# DSH（DeepSeek Harness）接入 Freefall MCP

DSH 的 MCP 客户端插件是 `@deepseek-ai/dsh-mcp-client`（desktop / terminal profile 已装）。
在 cordis patch 里插一条就多出 `freefall_*` 工具：

```yaml
- insert:
    - id: freefall-mcp
      name: '@deepseek-ai/dsh-mcp-client'
      config:
        serverName: freefall
        transport: stdio
        command: /Users/<you>/freefall/.venv/bin/freefall
        args: ["mcp"]
        startupTimeoutMs: 20000
        failOnStartupError: false
```

- 放进 `~/.dsh/profiles/<profile>/cordis.patch.yml`（追加），或临时 `dsh --patch ./dsh-mcp-patch.yml ...`。
- **command 用绝对路径**（`command -v freefall` 的输出；通常在 `<clone>/freefall/.venv/bin/freefall`）。
- 核对（只组合、不启动服务）：`dsh --profile web --dump-config | grep -A8 freefall-mcp`
- **要重启 DSH 才生效**（agent 不能替你重启 GUI）。
- 生效后工具名：`freefall_observe` / `freefall_run_task` / `freefall_task_status` / `freefall_tasks` / `freefall_act` / `freefall_point` / `freefall_decide` / `freefall_stop` / `freefall_set_mode`。
- 如果 profile 里没装 dsh-mcp-client：`dsh plugin --profile <profile> add @deepseek-ai/dsh-mcp-client`。
- 安全：在终端先 `freefall run --dry-run ...` 验证；MCP 工具同样走同一个 brain 和 safety gate。
