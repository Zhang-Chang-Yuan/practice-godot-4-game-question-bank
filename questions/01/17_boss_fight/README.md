# 第 17 题：Boss 战（17_boss_fight）

> 期：`01` ｜ 出题范围：`questions/L5-comprehensive.md` ｜ [返回题目索引](../../index.md)

**场景**：俯视 Boss 战。你（绿色三角）WASD 移动、按住空格自动朝 Boss 射击；Boss 周期性放环形弹幕；血量降到一半进入二阶段（打得更勤、弹幕更密更快）；打空 Boss 血 = 胜利，被弹幕打空血 = 失败；最佳分数存盘。

**工程**：`questions/01/17_boss_fight/`　**难度**：★★★★★

**这是收官题**，把前面串了一遍：射击（03）、受击与 HUD（04）、暂停（08）、状态/阶段（10）、存档（11/17）、弹幕生成（14 的实例化套路）、结算界面（05 的 UI）。

## 做成什么样

1. Boss 血条在上方，玩家 HP 在左上；Boss 每隔约 1.8 秒放一圈弹幕。
2. 你的子弹打中 Boss：血条下降，Boss 闪一下（`take_damage` 已实现）。
3. Boss 血量 ≤ 50%：进入二阶段 —— 攻击间隔明显变短、每圈弹幕数量变多、弹速变快（**只切一次**）。
4. 你被弹幕打到：HP -1；HP 归 0 → 显示失败结算，游戏停住。
5. 打空 Boss 血 → 显示胜利结算，分数 = 存活帧数累积。
6. 结算的分数超过历史最佳 → 写入 `user://boss_best.json`；重开游戏最佳分还在。
7. 结算后按 `R` 能立刻重开（即使游戏已暂停）。

## 知识点

阶段阈值（只升不降）、`Timer` 驱动的攻击节奏、环形弹幕（`Vector2.RIGHT.rotated(angle)`）、`Area2D` 命中回调、`get_tree().paused` 与 `PROCESS_MODE_ALWAYS`、结算 + 存档。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V17-1 | `scripts/boss.gd` `take_damage` | 第一次跌破 50% 时 `phase = 2`、`attack_timer.wait_time = 1.0`、`ring_count = 20`（要注意别每次掉血都切） |
| V17-2 | `_on_attack_timer_timeout` | 按 `ring_count` 均匀算角度，实例化子弹、设 `direction`/`speed`（二阶段更快）、挂到父节点 |
| V17-3 | `scripts/main.gd` `game_over` | 防重入 → 写结算文字（含最佳分）→ 破纪录则 `_save_best` → `get_tree().paused = true` |
| V17-4 | `_load_best` | 读 `user://boss_best.json`，没有就 0，JSON 要判 `is Dictionary` |

## 容易踩的坑

- 阶段判断写成 `if hp <= max_hp * 0.5` 而没有 `if phase == 1`：每次掉血都重设 `wait_time`，Boss 永远打不出第二发。
- 弹幕角度用 `i * ring_count` 而不是 `TAU * i / ring_count`：所有子弹朝一个方向。
- 子弹挂到 Boss 身上：Boss 死了子弹跟着消失（看起来像「赢了就清屏」，其实是你挂错了）。
- 结算时只 `paused = true` 没设 `PROCESS_MODE_ALWAYS`：按 R 没反应，只能强杀进程。
- `_load_best` 里直接 `d["best"]`：文件被手动改坏时报错。
- 胜利/失败都调 `game_over` 却没防重入：Boss 死的那一帧被多颗子弹同时判定，弹出两遍结算。

**参考**：`SakuyaCN/TowDownGame`（俯视射击与 Boss 结构）、`godot-demo-projects/2d/dodge_the_creeps`（结算与重开）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 上方 Boss 血条满，左上 HP 6；Boss 每隔约 1.8 秒放出一圈子弹 |
| 2 | 按住空格：子弹自动飞向 Boss，血条下降 |
| 3 | Boss 血量降到一半：**只切一次**二阶段，之后攻击间隔明显变短、一圈子弹变多更快（观察两轮即可判定） |
| 4 | 被子弹打中：HP -1；HP 归 0：出现失败结算，画面停住 |
| 5 | 打空 Boss 血：出现胜利结算，显示得分与最佳分 |
| 6 | 破纪录后重开游戏：一进来最佳分就是新纪录（`user://boss_best.json` 内容为 `{"best": 数字}`） |
| 7 | 结算后按 `R`：立刻重开一局（不需要重启程序） |
| 8 | 连续玩 3 分钟：不报错、不卡顿、子弹数量不会无限增长 |
