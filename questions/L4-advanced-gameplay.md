# L4 · 进阶玩法（第 13~15 题）

三题各代表一条技术线：**网格寻路（算法）**、**塔防（系统组合）**、**3D 第一人称（空间与射线）**。

参考：`statico/godot-roguelike-example`、`quiver-dev/tower-defense-godot4`、`Whimfoome/godot-FirstPersonStarter`、`godot-demo-projects/3d/kinematic_character`。

---

## 第 13 题：地牢寻路（13_astar_dungeon）

**场景**：16×9 的地牢，`#` 是墙。两只红色敌人在角落，要**绕开墙**一路追玩家。

**工程**：`questions/01/13_astar_dungeon/`　**难度**：★★★★☆

### 做成什么样

1. 敌人从角落出发，绕过墙块朝你逼近（不是直线撞墙）。
2. 你绕着柱子走，敌人会**重新规划**路线跟着绕。
3. 走完全程没有任何一只敌人穿墙。
4. 敌人追到身边就停在你身上（本题不做攻击）。
5. 你把敌人「甩」到墙另一边，它仍然能找到路（即使路很长）。

### 知识点

`AStarGrid2D`（`region` / `cell_size` / `diagonal_mode` / `update` / `set_point_solid` / `get_id_path`）、格子与像素互转、定时重算路径（不要每帧算）、`move_toward`。

### 给你的东西

- `MAP` 地图数据、`world_to_cell()`、`cell_to_world()`、`_draw()` 画网格 —— 都已实现。
- 敌人每 0.6 秒重算一次路径的**骨架**已搭好（`_repath` 被定时调用）。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V13-1 | `scripts/main.gd` `_ready` | 建 `AStarGrid2D`：设 `region`/`cell_size`/`diagonal_mode` → `update()` → 把 `#` 全部 `set_point_solid(true)` |
| V13-2 | `scripts/enemy.gd` `_repath` | 取玩家格子与自身格子 → `astar.get_id_path()` → 设 `path` 和 `path_index` |
| V13-3 | `_follow_path` | 朝 `path[path_index]` 的格子中心 `move_toward`，到达后 `path_index += 1` |

### 容易踩的坑

- **顺序**：先 `set_point_solid` 再 `update()`，障碍标记会被清掉 → 敌人直线穿墙。
- `get_id_path` 返回格子坐标，直接当 `position` 用 → 敌人瞬移到左上角。
- `path[0]` 是自己的格子，从它开始走会原地抖；从 `path[1]` 开始。
- 每帧 `_repath`：几十只怪时开销明显（本题用 0.6 秒间隔）。
- 无路径时 `get_id_path` 返回空数组，不判空会索引越界。

**参考**：`statico/godot-roguelike-example`（Roguelike 地图/视野/寻路）、`godot-demo-projects/2d/navigation`

---

## 第 14 题：塔防（14_tower_defense）

**场景**：敌人沿固定路线从左往右走，走到终点扣 1 命。点地图上的蓝框花 40 金造塔，塔自动打射程内最近的敌人；打死敌人给金币；无限波次。

**工程**：`questions/01/14_tower_defense/`　**难度**：★★★★☆

### 做成什么样

1. 开局金币 80，第 1 波自动开始，敌人按 1.6 秒间隔沿路线走出来。
2. 点一个蓝框 → 塔出现，金币 -40；金币不够时点了没反应。
3. 敌人进入塔射程 → 塔朝它发子弹，敌人闪白、掉血，血空后消失并给金币。
4. 塔只打**最近的**一个，不会同时打一片。
5. 敌人走到路线尽头 → 生命 -1；生命归零 → 清场、重置金币与波次、重新开始。
6. 一波敌人出完后停 2 秒，自动开下一波（第 N 波数量更多）。

### 知识点

`get_nodes_in_group` + 距离比较、冷却计时、场景实例化（子弹/敌人）、波次状态（剩余数量 + Timer）、金币/生命的经济循环、`_draw` 画路线和空位。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V14-1 | `scripts/tower.gd` `_find_target` | 遍历 `enemy` 组，返回射程内距离最近的那个（没有就 `null`） |
| V14-2 | `tower.gd` `_process` | 冷却到了 → 找目标 → 实例化子弹 `setup(位置, 目标, damage)` → 重置冷却 |
| V14-3 | `scripts/main.gd` `_on_spawn_tick` | 还有剩余就生成敌人并 `-1`；没有了就停 Timer 并 2 秒后 `_start_wave()` |

### 容易踩的坑

- 子弹挂到塔身上：塔被删（重开）时子弹一起消失，看起来像「子弹半路没了」。要挂到 `Tower` 的父节点（`Towers`）或关卡的 `Enemies` 同级容器。
- 目标在飞行途中被别的塔打死：子弹里 `is_instance_valid(target)` 判空，否则报 `previously freed`。
- 用 `position` 而不 `global_position` 取敌人位置：塔和敌人父节点不同，距离算错，永远打不到。
- 波次用 `while` 一次性刷完：所有敌人叠在一个点上。
- 生命归零只重置 `lives` 不清场：旧敌人继续走，瞬间又掉光。

**参考**：`quiver-dev/tower-defense-godot4`（**Godot 4.7** 塔防模板）、`ape1121/Godot-4-Tower-Defense-Template`

---

## 第 15 题：3D 第一人称射击（15_fps_3d）

**场景**：3D 房间，地面上摆着 3 个灰色方块靶。WASD 走、鼠标转视角、左键/空格开枪（屏幕中心射线），打中的靶子会闪橙色，左上角显示命中总数。

**工程**：`questions/01/15_fps_3d/`　**难度**：★★★★☆

### 做成什么样

1. 启动后鼠标被捕获（隐藏并锁定）。
2. 移动鼠标：视角左右转（整个人转）、上下看（只转相机），**抬头到顶也不会翻跟头**。
3. WASD：相对当前朝向移动；不会飞起来，也不会掉进地板。
4. 对着靶子开枪：靶子闪橙、左上角计数 +1。
5. 对着空地开枪：什么都不发生，不报错。
6. 点鼠标左键可以切换「捕获/释放」鼠标（默认已实现，方便你切出去）。

### 知识点

`CharacterBody3D` + `Camera3D`、`rotate_y` 与 `camera.rotate_x` 的分工、`clampf` 限制俯仰、`transform.basis * Vector3(input.x, 0, input.y)`、`Input.mouse_mode`、`project_ray_origin/normal`、`PhysicsRayQueryParameters3D` + `intersect_ray`、`hit.get("collider")`。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V15-1 | `scripts/player.gd` `_unhandled_input` | 鼠标移动：`rotate_y(-dx * sens)`、`camera.rotate_x(-dy * sens)`、把 `camera.rotation.x` 夹在 ±85° |
| V15-2 | `_physics_process` | 用 `transform.basis` 把 2D 输入转成 3D 方向，赋 `velocity.x/z`，加重力，`move_and_slide()` |
| V15-3 | `_shoot` | 屏幕中心 → `project_ray_origin/normal` → 乘 100 → `intersect_ray` → `collider` 在 `target` 组则 `hit()` |

### 容易踩的坑

- 俯仰也加在人物身上：整个身体后仰，走起来像滑冰。左右转身体、上下只转相机。
- 忘了 `clampf`：视角越过 90° 会翻转。
- 射线只投 1 米（不乘长度）：贴脸也打不到。
- 用 `hit["collider"]`：没打中时 `hit` 是空字典，直接索引报错。用 `.get()`。
- 靶子只有 `MeshInstance3D` 没有 `CollisionShape3D`：射线穿过它。
- `velocity.y` 不减：人物浮空；减太多：掉出地板（地面要有 `StaticBody3D` + 碰撞）。

**参考**：`Whimfoome/godot-FirstPersonStarter`（Godot 4 FPS 控制器模板）、`godot-demo-projects/3d/kinematic_character`、`3d/platformer`
