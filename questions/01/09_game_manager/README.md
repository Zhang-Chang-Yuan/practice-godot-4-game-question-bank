# 第 09 题：全局游戏管理器（09_game_manager）

> 期：`01` ｜ 出题范围：`questions/L3-system-architecture.md` ｜ [返回题目索引](../../index.md)

**场景**：两个关卡。吃宝石加分、走到金色终点传送到下一关，分数跨关卡累计，HUD 始终显示总分和当前关数。

**工程**：`questions/01/09_game_manager/`　**难度**：★★★☆☆

## 做成什么样

1. 启动在关卡 1，HUD 显示「得分 0」。
2. 吃一颗宝石（+10），HUD 立刻变「得分 10」。
3. 走到金色终点 → 进入关卡 2，分数**不丢**，右上角变「第 2 关」。
4. 在关卡 2 吃宝石继续累加。
5. 关卡 2 的终点 → 回到关卡 1 并**重置分数**。
6. 全部逻辑里，关卡场景**不知道下一关是哪个文件**（由 `Game` 决定）。

## 知识点

Autoload 单例（工程已配 `Game`）、自定义 `signal` 的 `emit`、`change_scene_to_file` 的时序（`await get_tree().process_frame`）、`is_in_group` 判玩家。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V09-1 | `global/game_manager.gd` `add_score` | `score += amount` 后 `score_changed.emit(score)` |
| V09-2 | `goto_level` | 越界检查 → 记 `level_index` → `change_scene_to_file` → 等一帧 → `level_loaded.emit(...)` |
| V09-3 | `scripts/level.gd` `_on_goal_entered` | 判玩家；算下一关（最后一关回第 1 关并 `reset_run()`）；调 `Game.goto_level` |
| V09-4 | `scripts/hud.gd` `_ready` | 连 `score_changed` 与 `level_loaded`，并先同步一次当前分数 |

## 容易踩的坑

- 信号已声明（`signal score_changed(...)`），但忘了 `emit`：HUD 永远是 0，而且不报错——最难查的一类 bug。
- `change_scene_to_file` 后立刻 `emit`：这时新场景还没 `_ready`，监听者不存在，信号丢失。要 `await get_tree().process_frame`。
- 在关卡脚本里 `change_scene_to_file("res://scenes/level_2.tscn")`：能跑，但加第三关就要改所有关卡——这就是「该由管理器管」的原因。
- 吃宝石重复计分：宝石 `queue_free()` 前被同一帧连撞两次。

**参考**：`godot-demo-projects/2d/dodge_the_creeps`（计分骨架）、`statico/godot-roguelike-example`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 启动在关卡 1，HUD：「得分 0」「第 1 关」 |
| 2 | 吃宝石：得分 +10，HUD 立即更新 |
| 3 | 走到金色终点：切到关卡 2，**得分保留**，右上角「第 2 关」 |
| 4 | 关卡 2 继续吃宝石，分数继续累加 |
| 5 | 关卡 2 的终点：回到关卡 1，得分**归 0** |
| 6 | 全程没有「信号丢失导致 HUD 不更新」的现象 |
