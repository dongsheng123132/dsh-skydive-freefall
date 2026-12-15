# 安全闸门 + 命令语法 + 即时命令

## 安全五则

1. **默认 dry-run**：CLI 不加 `--live` 就只打印将要执行的事；App 默认 Background。
2. **不可撤销才问**：发消息/邮件、删除、付款、输入凭证会先确认；其余直接跑。
3. **Esc 两次（1 秒内）停一切**；`--live` 若不能监听 Esc 会拒绝启动。动鼠标/键盘在 CLI 和 Drive/Dry-run 下暂停。
4. **密码不进**：密码/安全输入框的值永不读取、不发送。
5. **无遥测**：计时日志只在本机 `runs/`。屏幕/语音只发给你选的模型 provider；敏感场景用本地模型。
   MCP 只绑 127.0.0.1 + bearer token。

## 四种模式

| 模式 | 行为 |
|---|---|
| `dry-run` | 只计划、打印、不注入任何事件（默认） |
| `background` | 在目标 App 里操作，你自己的指针不动（App 默认） |
| `drive` | 真移动鼠标/键盘（App 里需在 Settings 手动允许） |
| `guide` | 只解释、指、画圈，不操作 |

## 命令语法（planner 一行一条，边写边执行）

```
move X Y            click X Y [left|right|middle] [xN]     double X Y
drag X1 Y1 X2 Y2    scroll X Y DX DY                        type "text"
press KEY[+KEY]     hold KEY | release KEY                  wait MS
hold mouse [left|right|middle] | release mouse
inspect X Y W H     say "short spoken reply"                done "summary"
task add "..." | task activate ID | task done ID | note "..."
point "Click the \"Apply\" button"   (pointer lane, when configured)
press #N            type #N "text"      focus #N             (accessibility element N)
open "Safari"       open "Downloads"
point X Y ["label"] | point #N ["label"]                    (Guide mode)
circle X Y R        arrow X1 Y1 X2 Y2   highlight X Y W H   clear
```

## 即时命令（不走模型，毫秒级）

| 说/打 | 执行 |
|---|---|
| scroll up / down [N]，scroll down a bit | 滚动 |
| next tab / previous tab | `press control+tab` / `control+shift+tab` |
| zoom in / zoom out | `press cmd+=` / `cmd+-` |
| press cmd+t, press return | `press ...` |
| click / double click / right click | 指针处点击 |
| type hello, type "see you at 5, ok" | `type "..."` |
| open Safari, open the Downloads folder | `open "..."` |
| again / a little more | 重复上次滚动（15 秒内有效） |

坐标是截图像素；执行器映射到屏幕坐标。只对一个 App 时，每轮会附该 App 的无障碍元素 `#N`，可用元素编号而不是猜像素（执行前会复核元素有没有变）。
