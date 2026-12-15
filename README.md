# dsh-skydive-freefall

**Skydive 式电脑操作，给 DeepSeek Harness（DSH）。** Two DSH skills built around [Freefall](https://github.com/walidboulanouar/freefall) — the MIT open-source "talk, it clicks" macOS agent (an open-source alternative to OpenAI Skydive, released Dec 14, 2026).

> Freefall is © walidboulanouar, MIT. This repo is an independent integration guide + a goal-loop skill. Not affiliated with OpenAI; "Skydive" is OpenAI's product name, used here only for comparison.

## What's inside

| Skill | What it does |
|---|---|
| [`skills/freefall-skydive-computer-use`](skills/freefall-skydive-computer-use/SKILL.md) | Install Freefall on macOS 14+, run `make doctor` / `make demo`, dry-run → live, then wire its MCP server into **DSH** (`@deepseek-ai/dsh-mcp-client`), Claude Code or Codex. Safety gates, 9 MCP tools, acceptance checklist. |
| [`skills/skydive-loop-goal-mode`](skills/skydive-loop-goal-mode/SKILL.md) | Goal-mode loop for agent work: goal contract → smallest step → independent verification → record → repair ×N — with budget, stop conditions and anti-cheat rules. Pairs with Freefall for computer-use loops. |

## Install (DSH)

```bash
git clone https://github.com/dongsheng123132/dsh-skydive-freefall
cd dsh-skydive-freefall
./install.sh                 # copies the two skill folders into ~/.dsh/skills/
# restart DSH (or start a new session) — skills are discovered at session start
```

Manual install: `cp -R skills/* ~/.dsh/skills/`.

Check that DSH sees them in the skill catalog (new session), or:

```bash
ls ~/.dsh/skills | grep -E 'freefall|skydive'
```

## Quick start for the computer-use skill

```bash
# 1. install Freefall (macOS 14+, Xcode CLT, Python 3.11+/uv)
git clone https://github.com/walidboulanouar/freefall && cd freefall && make app
make doctor        # permissions: Screen Recording, Accessibility, Input Monitoring
make demo          # scripted dry run, no key
# 2. try a dry run, then live
freefall run --dry-run --text "open Safari" --provider openrouter:anthropic/claude-haiku-5.5
# 3. wire it into DSH as an MCP server
cp skills/freefall-skydive-computer-use/templates/dsh-mcp-patch.yml ~/.dsh/profiles/<profile>/cordis.patch.yml  # merge, see reference
dsh --profile <profile> --dump-config | grep -A6 freefall-mcp
# 4. restart DSH; then the agent can call freefall_observe / freefall_run_task / ...
```

Full details: [`skills/freefall-skydive-computer-use/references/dsh-integration.md`](skills/freefall-skydive-computer-use/references/dsh-integration.md).

## Safety (read this)

- **dry-run first** — `freefall run` defaults to dry-run; `--live` asks for confirmation.
- **Esc twice** (within 1s) stops everything; `freefall_stop` also stops.
- Asks only before what you can't undo: sending messages/email, deleting, payments, entering credentials. Passwords are never read.
- MCP stays local; HTTP binds `127.0.0.1` and needs a bearer token.
- Screen/voice frames go only to the model provider you chose — pick a local model (Ollama) if that is not acceptable.

## Also on WorkBuddy

The same two skills are listed on Tencent WorkBuddy as paid skills (¥49 one-time):
`Skydive 式电脑操作` (os_996f10d762c8bfba) and `Skydive 式目标循环` (os_c1b8c8ff7ddb6de4) — pending review.

## License

- Skill text in this repo: MIT (see `LICENSE`).
- Freefall and `LICENSE-freefall.txt` (inside the computer-use skill) remain MIT by walidboulanouar.
