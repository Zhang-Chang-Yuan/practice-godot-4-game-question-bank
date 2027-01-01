# 题目索引

17 个独立 Godot 4.7 **游戏**工程，`F5` 直接能跑，核心实现留 `TODO`。参考对象是 GitHub 上真实的 Godot 4 游戏项目。

| 期 | # | 工程 | 题目 | 难度 | 主要考点 | TODO |
| --- | --- | --- | --- | --- | --- | --- |
| 01 | 01 | `questions/01/01_platformer_move` | 平台跳跃手感 | ★★☆☆☆ | 重力、`Input.get_axis`、`is_on_floor` | 3 |
| 01 | 02 | `questions/01/02_coin_collect` | 收集金币 + 音效 | ★★☆☆☆ | `Area2D` 信号、`bind`、`AudioStreamPlayer` | 3 |
| 01 | 03 | `questions/01/03_bullet_shoot` | 俯视射击 | ★★☆☆☆ | `preload`/`instantiate`、冷却 `Timer`、`Marker2D` | 4 |
| 01 | 04 | `questions/01/04_hit_feedback` | 受击三件套 | ★★★☆☆ | 代码建 UI、着色器 `uniform` 动画、`Camera2D.offset` | 4 |
| 01 | 05 | `questions/01/05_main_menu` | 主菜单与转场 | ★★☆☆☆ | `pressed` 信号、`change_scene_to_file`、Tween 淡出 | 4 |
| 01 | 06 | `questions/01/06_inventory_grid` | 背包拖放 | ★★★☆☆ | `_get_drag_data` / `_can_drop_data` / `_drop_data` | 3 |
| 01 | 07 | `questions/01/07_dialogue_box` | 对话系统 | ★★★☆☆ | `RichTextLabel.visible_ratio`、JSON、动态按钮 | 4 |
| 01 | 08 | `questions/01/08_pause_settings` | 暂停与设置 | ★★★☆☆ | `get_tree().paused`、`process_mode`、`AudioServer`/`DisplayServer` | 4 |
| 01 | 09 | `questions/01/09_game_manager` | 全局管理器 | ★★★☆☆ | Autoload、全局信号、跨场景状态 | 4 |
| 01 | 10 | `questions/01/10_enemy_fsm` | 敌人 AI | ★★★★☆ | 节点状态机、视野 `Area2D`、多态 | 3 |
| 01 | 11 | `questions/01/11_save_slots` | 多存档槽 | ★★★☆☆ | 存档文件命名、元数据预览、动态生成行 | 4 |
| 01 | 12 | `questions/01/12_item_resource` | 物品与掉落 | ★★★☆☆ | `class_name Resource`、`@export enum`、权重随机 | 2 |
| 01 | 13 | `questions/01/13_astar_dungeon` | 地牢寻路 | ★★★★☆ | `AStarGrid2D`、格子↔像素、重算路径 | 3 |
| 01 | 14 | `questions/01/14_tower_defense` | 塔防 | ★★★★☆ | 索敌、波次生成、金币循环 | 3 |
| 01 | 15 | `questions/01/15_fps_3d` | 3D 第一人称 | ★★★★☆ | 鼠标视角 clamp、`transform.basis`、`intersect_ray` | 3 |
| 01 | 16 | `questions/01/16_rhythm_game` | 四键节奏 | ★★★★☆ | 谱面调度、判定窗口、连击 | 3 |
| 01 | 17 | `questions/01/17_boss_fight` | Boss 战（综合） | ★★★★★ | 阶段切换、环形弹幕、结算存档 | 4 |

合计 **58 处 TODO**。

---

## 按你想练的东西倒查

| 目标 | 做哪几题 |
| --- | --- |
| 先把手感练出来（平台/射击） | 01 → 03 |
| 做一套能用的游戏 UI | 04 → 05 → 08 |
| 背包/物品/数值系统 | 06 → 12 |
| 剧情与文本 | 07 |
| 工程结构（别写成一个大脚本） | 09 → 10 |
| 存档 | 11（也看 08、17） |
| 算法类玩法 | 13（寻路）→ 14（塔防）→ 16（判定窗口） |
| 3D | 15 |
| 完整做一个能玩的小游戏 | 01+03+04 → 17 |

## 推荐路线

- **3 天速通**：01、02、03、04、05
- **一周（做完整小游戏）**：01 → 03 → 04 → 09 → 10 → 17
- **偏系统/工程**：06 → 08 → 09 → 11 → 12
- **偏算法/挑战**：13 → 14 → 15 → 16 → 17

题面：`questions/L1-controls-and-basics.md`（01~04）、`questions/L2-game-ui.md`（05~08）、`questions/L3-system-architecture.md`（09~12）、`questions/L4-advanced-gameplay.md`（13~15）、`questions/L5-comprehensive.md`（16~17）。

当前 17 题全部属于第 `01` 期；后续新题按 `02`–`99` 期追加。
