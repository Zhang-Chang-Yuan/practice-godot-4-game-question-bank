# 参考资料

**只做题不要看别人的完整实现**——先卡住 30 分钟再看。这里的仓库用于对照「成熟项目是怎么组织的」，不是抄答案的地方（很多仓库的解法与本题库刻意不同）。

所有链接均已逐个确认可访问（HTTP 200）。

---

## 一、GitHub 游戏项目（按题对应）

### 塔防
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [quiver-dev/tower-defense-godot4](https://github.com/quiver-dev/tower-defense-godot4) | **4.7** | 路点、波次配置、塔的索敌与建造 UI，最贴第 14 题 |
| [ape1121/Godot-4-Tower-Defense-Template](https://github.com/ape1121/Godot-4-Tower-Defense-Template) | 4.3 | 另一套塔防骨架，重点看敌人沿路径的写法 |

### 俯视射击 / Boss
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [SakuyaCN/TowDownGame](https://github.com/SakuyaCN/TowDownGame) | 4.2 | 俯视射击的子弹池、Boss 多阶段、弹幕生成（第 03、17 题） |

### 平台跳跃
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [HarmonyHoney/CandyWrapper](https://github.com/HarmonyHoney/CandyWrapper) | 4.4 | 完整街机平台游戏，看 `CharacterBody2D` 手感与关卡切换（第 01 题） |

### Roguelike / 寻路 / 存档
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [statico/godot-roguelike-example](https://github.com/statico/godot-roguelike-example) | 4.6 | 视野、BSP 地图、背包与进度存档，对应第 11、13 题 |
| [EeroLai/abyssal-walker](https://github.com/EeroLai/abyssal-walker) | 4.6 | 动作 RPG 的敌人状态机与受击反馈（第 10 题） |
| [bitbrain/pandora](https://github.com/bitbrain/pandora) | 4.7 | 用 `Resource` 管理 RPG 物品/装备数据，看 `@export` 与 `.tres` 的工程化用法（第 12 题） |
| [don-tnowe/godot-wyvernbox-inventory](https://github.com/don-tnowe/godot-wyvernbox-inventory) | 4.4 | 背包网格与拖放，带稀有度的物品定义（第 06、12 题） |

### 节奏 / 三消 / 对话
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [bonjorno7/ExampleRhythmGame](https://github.com/bonjorno7/ExampleRhythmGame) | 4.3 | 轨道下落、判定窗口、谱面数据结构（第 16 题） |
| [gitbrent/godot-match-3](https://github.com/gitbrent/godot-match-3) | 4.4 | 网格类玩法的数据/表现分层 |
| [luiz734/match3_game](https://github.com/luiz734/match3_game) | 4.2 | 三消的交换与消除流程 |
| [hohfchns/DialogueQuest](https://github.com/hohfchns/DialogueQuest) | 4.6 | 对话节点与分支，对照第 07 题的 JSON 方案 |

### 3D / FPS / RTS
| 仓库 | Godot 版本 | 看什么 |
| --- | --- | --- |
| [Whimfoome/godot-FirstPersonStarter](https://github.com/Whimfoome/godot-FirstPersonStarter) | 4.2 | FPS 控制器的标准做法（第 15 题），注意它的鼠标视角写法 |
| [lampe-games/godot-open-rts](https://github.com/lampe-games/godot-open-rts) | 4.3 | RTS 框选、单位移动，导航与寻路的实战 |
| [Rhythia/Client](https://github.com/Rhythia/Client) | 4.7 | 用 C# 写的节奏游戏客户端，**语言不同**，只看判定逻辑的组织方式 |

## 二、Godot 官方示例（`godot-demo-projects`，master 分支）

直链格式：`https://github.com/godotengine/godot-demo-projects/tree/master/<路径>`

| 路径 | 对应题 | 内容 |
| --- | --- | --- |
| `2d/dodge_the_creeps` | 01、09、17 | 官方入门游戏：移动、计时刷怪、计分、结算 |
| `2d/kinematic_character` | 01 | `CharacterBody2D` 的地面检测与跳跃参数 |
| `2d/finite_state_machine` | 10 | 官方状态机写法（与本题库的结构对照） |
| `2d/role_playing_game` | 07、12 | RPG 的技能/物品数据组织 |
| `2d/navigation` | 13 | `NavigationAgent2D` 寻路（另一种路线，对比 `AStarGrid2D`） |
| `2d/isometric` | 13 | 斜 45° 地图的坐标换算 |
| `3d/platformer` | 15 | 3D 角色移动与跳跃 |
| `3d/kinematic_character` | 15 | 3D `CharacterBody3D` 标准空制器 |
| `3d/truck_town` | 15 | 载具物理与 3D 场景组织 |
| `3d/voxel` | 13 | 体素地图生成与碰撞 |
| `3d/physics_tests` | 15 | 射线、形状投射的调试场景 |
| `gui/control_gallery` | 05、06、08 | 所有 Control 控件的展示，做 UI 前必看 |
| `gui/drag_and_drop` | 06 | 官方拖放示例（`_get_drag_data` 系列） |
| `gui/rich_text_bbcode` | 12 | BBCode 富文本与上色 |
| `audio/bpm_sync` | 16 | 按 BPM 对齐音画，节奏游戏的地基 |
| `misc/2.5d` | 15、16 | 2D/3D 混合视角的取舍 |

## 三、官方文档（中文可切换）

| 主题 | 链接 |
| --- | --- |
| GDScript 基础 | https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_basics.html |
| 代码风格 | https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html |
| 单例 / Autoload | https://docs.godotengine.org/en/stable/tutorials/scripting/singletons_autoload.html |
| 信号 Signal | https://docs.godotengine.org/en/stable/getting_started/step_by_step/signals.html ｜ https://docs.godotengine.org/en/stable/classes/class_signal.html |
| Tween | https://docs.godotengine.org/en/stable/classes/class_tween.html |
| Resource | https://docs.godotengine.org/en/stable/classes/class_resource.html |
| `CharacterBody2D` | https://docs.godotengine.org/en/stable/classes/class_characterbody2d.html ｜ 教程 https://docs.godotengine.org/en/stable/tutorials/physics/using_character_body_2d.html |
| `Area2D` | https://docs.godotengine.org/en/stable/classes/class_area2d.html |
| `Camera3D` | https://docs.godotengine.org/en/stable/classes/class_camera3d.html |
| 射线检测 | https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html |
| `CanvasItem`（`_draw`） | https://docs.godotengine.org/en/stable/classes/class_canvasitem.html |
| 着色器语言 | https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html ｜ https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/canvas_item_shader.html |
| `AStarGrid2D` | https://docs.godotengine.org/en/stable/classes/class_astargrid2d.html |
| `FileAccess` | https://docs.godotengine.org/en/stable/classes/class_fileaccess.html |
| `DirAccess` | https://docs.godotengine.org/en/stable/classes/class_diraccess.html |
| `JSON` | https://docs.godotengine.org/en/stable/classes/class_json.html |
| `SceneTree`（`paused`/`process_mode`） | https://docs.godotengine.org/en/stable/classes/class_tree.html |
| `Timer` | https://docs.godotengine.org/en/stable/classes/class_timer.html |
| 容器与 UI 布局 | https://docs.godotengine.org/en/stable/tutorials/ui/gui_containers.html |

## 四、学完这 17 题之后

- **GDScript 性能**：官方 "Optimization using Servers"、"GDScript progress report" 系列。
- **美术管线**：`TileMapLayer`、`AnimatedSprite2D`、`SpriteFrames`，把本题库里用 `Polygon2D` 手画的方块换成真素材。
- **导出发布**：官方 "Exporting projects"，先做 Windows/Linux/Web 三端，再考虑 Steam。
- **架构**：`bitbrain/pandora` 与 `lampe-games/godot-open-rts` 的组织方式读两遍，比读十篇教程有用。
