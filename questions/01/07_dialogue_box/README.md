# 第 07 题：对话系统（07_dialogue_box）

> 期：`01` ｜ 出题范围：`questions/L2-game-ui.md` ｜ [返回题目索引](../../index.md)

**场景**：一段带分支的剧情（技师让你选「坐升降梯」还是「爬维修井」），文本要逐字打出来；有分支时出现选项按钮；打完最后一句显示结束。

**工程**：`questions/01/07_dialogue_box/`　**难度**：★★★☆☆

## 做成什么样

1. 启动就显示第一句，**一个字一个字**往外蹦（约 28 字/秒）。
2. 打字过程中按空格/点鼠标：**立刻显示整句**（跳过动画），再按一次才进下一句。
3. 遇到有选项的节点：打完字后出现两个按钮，点哪个走哪个分支。
4. 分支走完到 `next` 为空的节点：显示「对话结束」。
5. 数据来自 `res://data/dialogue.json`，改 JSON 加一句就能生效（不写死）。

## 知识点

`FileAccess` + `JSON.parse_string`、`RichTextLabel.visible_ratio`、`Tween` 时长按字数算、`_unhandled_input`、动态 `Button`、状态位（`typing`）。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V07-1 | `scripts/dialogue.gd` `_ready` | 读 JSON、判空、取 `start` 并 `_show_node()` |
| V07-2 | `_show_node` | `text = 节点文本`、`visible_ratio = 0`、Tween 到 1（时长 = 字数 / 28）、结束后 `typing = false` 并显示选项 |
| V07-3 | `_unhandled_input` | 空格/点击：打字中→直接显示全文；没在打字且无选项→跳 `next` |
| V07-4 | `_on_choice_pressed` | `_show_node(choice["next"])` |

## 容易踩的坑

- 用 `text_label.text += 一个字` 做打字机：`RichTextLabel` 每帧重排，字多了会卡；用 `visible_ratio`。
- 打字没结束就允许点选项：玩家没读完就跳走（所以选项要等 `typing == false` 再生成）。
- `JSON.parse_string` 失败返回 `null`，不判空 → 下一行崩。
- 有选项的节点也允许空格推进：会绕过选择直接跳过。

**参考**：`hohfchns/DialogueQuest`（Godot 4 对话系统）、`godot-demo-projects/2d/role_playing_game`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 启动即显示「技师 阿岚」与第一句，文字**逐字出现** |
| 2 | 打字中按空格：立刻显示整句（不是跳下一句） |
| 3 | 再按空格：进入第二句（提问句） |
| 4 | 第二句打完后出现两个按钮「坐升降梯（稳）」「爬维修井（快）」 |
| 5 | 点任意一个：显示对应台词；再按空格 → 「对话结束」 |
| 6 | 修改 `data/dialogue.json` 里的文本，重启后显示新文本 |
