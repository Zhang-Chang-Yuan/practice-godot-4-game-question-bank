# 第 02 题：收集金币 + 程序化音效（02_coin_collect）

> 期：`01` ｜ 出题范围：`questions/L1-controls-and-basics.md` ｜ [返回题目索引](../../index.md)

**场景**：俯视小房间，5 枚金币在转。角色走过去吃掉，金币消失、响一声「叮」、HUD 计数 +1；吃完显示完成。

**工程**：`questions/01/02_coin_collect/`　**难度**：★★☆☆☆

## 做成什么样

1. 走近金币，金币消失，HUD 变 `金币：1 / 5`。
2. 每次吃到都响一声（音高可以一样）。
3. 同一枚金币只算一次。
4. 5 枚吃完，底部出现「全部收集完成！」。

## 知识点

`Area2D` + `body_entered`、`Callable.bind()`、`is_in_group()`、`queue_free()`、`AudioStreamPlayer.play()`、代码合成 `AudioStreamWAV`。

> `scripts/sfx.gd` **已实现**：用正弦波 + 衰减包络合成一个短音。读一遍，这是「没有素材也能出声」的常用手段。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V02-1 | `scripts/main.gd` `_ready` | 遍历 `%Coins` 的子节点，把每枚的 `body_entered` 连到 `_on_coin_body_entered`，用 `.bind(coin)` 带上金币本身 |
| V02-2 | `_on_coin_body_entered` | 判玩家（`is_in_group("player")`）、判 `coin.collected`；播放 `$Player/Bell`（`stream = Sfx.beep(1046.0)`）、`coin.queue_free()`、`collected += 1`、调 `_refresh_ui()` |
| V02-3 | `_refresh_ui` | 刷新计数文字；满 5 时显示完成提示 |

## 容易踩的坑

- 用 `area_entered`：玩家是 `CharacterBody2D`，必须用 `body_entered`。
- 不判 `collected`：站在金币上每帧触发，一次吃出 60 分。
- `queue_free()` 之后同帧又访问该金币 → `previously freed`。
- 忘了 `add_to_group("player")`（玩家脚本里已加，别删）。

**参考**：`godot-demo-projects/2d/dodge_the_creeps`（Area2D + 信号的经典结构）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 初始「金币：0 / 5」 |
| 2 | 碰到金币：金币消失，计数 +1，**听到一声短促的「叮」** |
| 3 | 计数到 5 时底部出现「全部收集完成！」 |
| 4 | 站在金币原位不动，计数不会继续涨 |
| 5 | 输出面板无 `previously freed` 之类错误 |
