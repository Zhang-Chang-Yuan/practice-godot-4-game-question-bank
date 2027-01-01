# 第 13 题：地牢寻路（13_astar_dungeon）

> 期：`01` ｜ 出题范围：`questions/L4-advanced-gameplay.md` ｜ [返回题目索引](../../index.md)

**场景**：16×9 的地牢，`#` 是墙。两只红色敌人在角落，要**绕开墙**一路追玩家。

**工程**：`questions/01/13_astar_dungeon/`　**难度**：★★★★☆

## 做成什么样

1. 敌人从角落出发，绕过墙块朝你逼近（不是直线撞墙）。
2. 你绕着柱子走，敌人会**重新规划**路线跟着绕。
3. 走完全程没有任何一只敌人穿墙。
4. 敌人追到身边就停在你身上（本题不做攻击）。
5. 你把敌人「甩」到墙另一边，它仍然能找到路（即使路很长）。

## 知识点

`AStarGrid2D`（`region` / `cell_size` / `diagonal_mode` / `update` / `set_point_solid` / `get_id_path`）、格子与像素互转、定时重算路径（不要每帧算）、`move_toward`。

## 给你的东西

- `MAP` 地图数据、`world_to_cell()`、`cell_to_world()`、`_draw()` 画网格 —— 都已实现。
- 敌人每 0.6 秒重算一次路径的**骨架**已搭好（`_repath` 被定时调用）。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V13-1 | `scripts/main.gd` `_ready` | 建 `AStarGrid2D`：设 `region`/`cell_size`/`diagonal_mode` → `update()` → 把 `#` 全部 `set_point_solid(true)` |
| V13-2 | `scripts/enemy.gd` `_repath` | 取玩家格子与自身格子 → `astar.get_id_path()` → 设 `path` 和 `path_index` |
| V13-3 | `_follow_path` | 朝 `path[path_index]` 的格子中心 `move_toward`，到达后 `path_index += 1` |

## 容易踩的坑

- **顺序**：先 `set_point_solid` 再 `update()`，障碍标记会被清掉 → 敌人直线穿墙。
- `get_id_path` 返回格子坐标，直接当 `position` 用 → 敌人瞬移到左上角。
- `path[0]` 是自己的格子，从它开始走会原地抖；从 `path[1]` 开始。
- 每帧 `_repath`：几十只怪时开销明显（本题用 0.6 秒间隔）。
- 无路径时 `get_id_path` 返回空数组，不判空会索引越界。

**参考**：`statico/godot-roguelike-example`（Roguelike 地图/视野/寻路）、`godot-demo-projects/2d/navigation`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 能看到 16×9 网格与若干深灰墙块 |
| 2 | 敌人从角落出发，**绕开墙**朝你移动 |
| 3 | 你贴着墙绕圈，敌人会改道跟上（不会卡在墙角） |
| 4 | 整局没有任何敌人穿过深灰格 |
| 5 | 你把自己关在墙后死角外：敌人仍然绕远路找过来 |
| 6 | 敌人贴到你身上后停住，不会抖动或穿模乱跳 |
