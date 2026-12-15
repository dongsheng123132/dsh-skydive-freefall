# 用本机 magpie gateway 当 planner（无需 API key）

magpie（macOS 本机网关，`/Applications/magpie.app`）在 **`http://127.0.0.1:3425/v1`** 暴露 OpenAI 兼容接口（`GET /v1/models` 可列 78 个模型，其中 66 个 input 含 image）。Freefall 用 `openai-compatible` provider 指过去即可。

## 配置（推荐：用户级）

`~/.config/freefall/config.toml`：

```toml
provider = "openai-compatible:group/t3-cheap"
decider = "local"

[base_urls]
openai-compatible = "http://127.0.0.1:3425/v1"
```

然后 `freefall run --dry-run --text "..."` 就默认走 magpie。

## 单次用（不改配置）

```bash
cat > /tmp/freefall-magpie.toml <<'T'
[base_urls]
openai-compatible = "http://127.0.0.1:3425/v1"
T
freefall run --config /tmp/freefall-magpie.toml --dry-run --text "show me a dry run" \
  --provider openai-compatible:group/t3-cheap --decider local
```

- 不需要 key（magpie 本机不鉴权；`openai-compatible` 的 key 为空就不发 Authorization）。
- 列模型：`curl -s http://127.0.0.1:3425/v1/models | python3 -c "import json,sys;[print(m['id']) for m in json.load(sys.stdin)['data']]"`

## 实测（2026-12-15）

- `group/t3-cheap`、`group/smart-split-dayuse`、`auto/kimi-k3`、`auto/deepseek-v4.1-flash-free` 走 `/v1/chat/completions` 都 200。
- `group/t3-cheap` → Freefall dry-run：读屏（1280×827 / 80KB）→ `move 343 316` + `wait 500` + `done "..."`，1 turn / 3 commands / 全 would post（约 18s，net 13.4s）。
- 注意：`auto/deepseek-v4.1-flash-free` 等 reasoning 模型在 max_tokens 很小时 content 可能空（reasoning 占满）；Freefall 默认 max_tokens 600，够用但看情况调大。
- magpie 某 provider 限流时返回 429（结构化 error，比如 "Command Code Plan weekly limit"）→ 换一个模型即可。
- 跑 `freefall` 前记得清 proxy 环境变量（见 troubleshooting：all_proxy socks5 → socksio；NO_PROXY `[::1]` → httpx InvalidURL）。
