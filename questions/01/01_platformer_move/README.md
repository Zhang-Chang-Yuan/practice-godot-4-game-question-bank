# 第 01 题：平台跳跃手感（01_platformer_move）

> 期：`01` ｜ 出题范围：`questions/L1-controls-and-basics.md` ｜ [返回题目索引](../../index.md)

**场景**：横版关卡，三层浮空平台 + 地面。方块角色要能左右跑、跳上平台、掉下去自动回出生点。

**工程**：`questions/01/01_platformer_move/`　**难度**：★★☆☆☆

## 做成什么样

1. 角色受重力往下落，站在地面上不动（不是悬空也不是匀速漂）。
2. `←/→` 左右跑；松键立刻停。
3. `空格` 跳一次；**按住空格不会连续起跳**；在空中按空格无效。
4. 跳上第二层、第三层平台都站得住。
5. 跳出地图掉到屏幕下方 → 回到出生点。

## 知识点

`CharacterBody2D`、`velocity`、`move_and_slide()`、`Input.get_axis()`、`is_on_floor()`、`Input.is_action_just_pressed`、像素/秒 与 delta 的关系。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V01-1 | `scripts/player.gd` `_physics_process` | 加重力：`velocity.y += GRAVITY * delta` |
| V01-2 | 同上 | 水平：`Input.get_axis("ui_left","ui_right") * SPEED` 赋给 `velocity.x` |
| V01-3 | 同上 | 跳跃：`is_action_just_pressed("ui_accept") and is_on_floor()` 时 `velocity.y = JUMP_VELOCITY` |

**进阶（自己加）**：可变跳跃高度（松键时把 `velocity.y` 截断一半）、土狼时间（离开平台 0.1 秒内仍可跳）。

## 容易踩的坑

- 用 `position.x += ...` 代替 `velocity.x`：能走，但 `is_on_floor()` 失效、会穿平台。
- 用 `is_action_pressed` 判跳跃：按住就一路连跳。
- 忘了 `velocity.y` 有上限：长按跳跃时会「原地抖」。
- `move_and_slide()` 写在重力之前：这一帧的落地判定用的是上一帧状态，脚下会打滑。

**参考**：`godot-demo-projects/2d/kinematic_character`、`HarmonyHoney/CandyWrapper`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 开局角色被重力拉到地面并停住（不悬空、不匀速下坠） |
| 2 | `←/→` 能左右跑，松键立刻停 |
| 3 | 空格起跳，**按住不松只跳一次** |
| 4 | 从地面能跳上第一层平台（高度差约 140 像素），再跳到第二、第三层都站得住 |
| 5 | 走出地面边缘会掉下去，掉到屏幕下方后回到出生点（右上角） |
| 6 | 在平台边缘来回走不会「陷进去」或「抖」 |
