# L3 · 系统架构（第 09~12 题）

到了这一层，问题不再是「怎么让一个节点动」，而是「十来个节点怎么不互相纠缠」。四道题：**全局管理器 / 敌人 AI / 存档 / 数据资源**。

参考：`statico/godot-roguelike-example`、`EeroLai/abyssal-walker`、`bitbrain/pandora`、`godot-demo-projects/2d/finite_state_machine`。

---

## 第 09 题：全局游戏管理器（09_game_manager）

**场景**：两个关卡。吃宝石加分、走到金色终点传送到下一关，分数跨关卡累计，HUD 始终显示总分和当前关数。

**工程**：`questions/01/09_game_manager/`　**难度**：★★★☆☆

### 做成什么样

1. 启动在关卡 1，HUD 显示「得分 0」。
2. 吃一颗宝石（+10），HUD 立刻变「得分 10」。
3. 走到金色终点 → 进入关卡 2，分数**不丢**，右上角变「第 2 关」。
4. 在关卡 2 吃宝石继续累加。
5. 关卡 2 的终点 → 回到关卡 1 并**重置分数**。
6. 全部逻辑里，关卡场景**不知道下一关是哪个文件**（由 `Game` 决定）。

### 知识点

Autoload 单例（工程已配 `Game`）、自定义 `signal` 的 `emit`、`change_scene_to_file` 的时序（`await get_tree().process_frame`）、`is_in_group` 判玩家。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V09-1 | `global/game_manager.gd` `add_score` | `score += amount` 后 `score_changed.emit(score)` |
| V09-2 | `goto_level` | 越界检查 → 记 `level_index` → `change_scene_to_file` → 等一帧 → `level_loaded.emit(...)` |
| V09-3 | `scripts/level.gd` `_on_goal_entered` | 判玩家；算下一关（最后一关回第 1 关并 `reset_run()`）；调 `Game.goto_level` |
| V09-4 | `scripts/hud.gd` `_ready` | 连 `score_changed` 与 `level_loaded`，并先同步一次当前分数 |

### 容易踩的坑

- 信号已声明（`signal score_changed(...)`），但忘了 `emit`：HUD 永远是 0，而且不报错——最难查的一类 bug。
- `change_scene_to_file` 后立刻 `emit`：这时新场景还没 `_ready`，监听者不存在，信号丢失。要 `await get_tree().process_frame`。
- 在关卡脚本里 `change_scene_to_file("res://scenes/level_2.tscn")`：能跑，但加第三关就要改所有关卡——这就是「该由管理器管」的原因。
- 吃宝石重复计分：宝石 `queue_free()` 前被同一帧连撞两次。

**参考**：`godot-demo-projects/2d/dodge_the_creeps`（计分骨架）、`statico/godot-roguelike-example`

---

## 第 10 题：敌人 AI 状态机（10_enemy_fsm）

**场景**：一只红色敌人在两堵「隐形墙」之间来回巡逻。玩家进入它的视野（半径 210）就追；追到身边（70 像素）就进入攻击状态，每 0.9 秒打你 1 点血；玩家跑出视野就回去巡逻。

**工程**：`questions/01/10_enemy_fsm/`　**难度**：★★★★☆

### 做成什么样

1. 启动后敌人在 180~520 之间来回走，控制台打印 `[Enemy] 巡逻`。
2. 玩家靠近到视野内：打印 `[Enemy] 追击`，敌人朝玩家跑（速度明显比巡逻快）。
3. 贴到身边：打印 `[Enemy] 攻击`，站着不动，你 HP 每隔约 1 秒 -1（HUD 变）。
4. 你跑远（超出视野）：敌人回到巡逻，不再掉血。
5. 反复进出视野不会报错、不会出现「两个状态同时跑」。

### 知识点

节点式状态机（基类 + 子节点）、`class_name` 继承、多态、`Area2D` 做视野、状态之间共享 `enemy` 引用、`exit()`/`enter()` 的职责。

### 工程结构

```
Enemy (CharacterBody2D)        enemy.gd    只提供能力：can_see() / flash() / attack_range
├─ Vision (Area2D)             视野圈
└─ StateMachine (Node)         enemy_machine.gd   ← 你要写
   ├─ Patrol                   patrol_state.gd    已实现（范例）
   ├─ Chase                    chase_state.gd     ← 你要写移动
   └─ Attack                   attack_state.gd    已实现
```

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V10-1 | `enemy_machine.gd` `_ready` | 收集 `EnemyState` 子节点进 `states`、给每个设 `enemy`/`machine`、`initial_state` 进场 |
| V10-2 | `change_state` | 查表 → 空/重复直接返回 → `exit()` → 换 → `enter(prev)` |
| V10-3 | `chase_state.gd` `update` | 朝玩家方向 `velocity` + `move_and_slide()` |

### 容易踩的坑

- `Vision` 的 `Area2D` 只监测 `body`：玩家必须是物理体（本题是 `CharacterBody2D`），否则 `body_entered` 不触发。
- `exit()` 里没清 `velocity`：切到攻击状态后敌人还会滑一段。
- 状态里用 `get_node("../../Player")`：场景一改就崩；本题用 `get_first_node_in_group("player")`。
- `change_state` 里不判「同一个状态」：巡逻 `update` 每帧都调一次，控制台刷屏。
- 三个状态的 `update` 都会跑：只有 `current` 该跑，别在 `_physics_process` 里遍历所有状态。

**参考**：`godot-demo-projects/2d/finite_state_machine`（官方写法）、`EeroLai/abyssal-walker`（动作 RPG 敌人）

---

## 第 11 题：多存档槽（11_save_slots）

**场景**：三个存档槽。点「模拟玩一会儿」推进度（时间/分数/关卡），可存到任意槽、读回来、删掉。每行要显示这个槽的**摘要**（第几关、多少分、多久、什么时候存的）。

**工程**：`questions/01/11_save_slots/`　**难度**：★★★☆☆

### 做成什么样

1. 三行槽位，初始都是「槽 N 空」。
2. 玩一会儿 → 点槽 1「保存」→ 该行变成摘要（含关数、分数、`mm:ss`、时间戳）。
3. 改变进度后点「读取」→ 顶部当前进度回到存档时的值。
4. 点「删除」→ 该行回到「空」，文件真的没了。
5. 三个槽互不影响；关掉程序重开，有存档的槽仍然显示摘要。

### 知识点

`user://` 文件命名约定（`slot_0.json`…）、`JSON.stringify(data, "\t")`、`FileAccess`/`DirAccess.remove_absolute`、`Time.get_datetime_string_from_system`、动态生成 UI 行、数据与展示分离。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V11-1 | `_on_save_pressed` | 复制进度 + 写 `saved_at` → 写文件（判 null）→ `_refresh_all()` |
| V11-2 | `_on_load_pressed` | 文件不存在提示；否则读 JSON 覆盖 `progress`（数字要 `int()`）→ 刷新 |
| V11-3 | `_on_delete_pressed` | 删文件 → `_refresh_all()` |
| V11-4 | `_refresh_all` | 三行文字：有存档显示摘要（含 `mm:ss`），无存档显示「空」 |

### 容易踩的坑

- 只存「当前进度」不存时间戳：列表里看不出哪个是新的。
- JSON 读回来数字是 `float`：`"%d" % seconds` 直接格式化会出错或显示 `90.000000`。
- 用 `FileAccess.open(path, WRITE)` 却忘了判 `null`（磁盘满/权限问题时会崩）。
- `_refresh_all` 写在保存回调里而不复用：删除后列表不更新。
- 存档路径写成 `res://`：导出后是只读的，必须 `user://`。

**参考**：`statico/godot-roguelike-example`（Roguelike 的进度存档）

---

## 第 12 题：物品资源与权重掉落（12_item_resource）

**场景**：击杀怪物掉落装备。四件装备（普通/稀有/史诗/传说）各自有权重，越稀有越难掉；日志里按稀有度上色。

**工程**：`questions/01/12_item_resource/`　**难度**：★★★☆☆

### 做成什么样

1. 点「击杀」按钮，日志多一行，形如「【稀有】精铁长刀　攻击力 +24」，颜色随稀有度变化。
2. 连点 40 次：普通最多、传说最少（明显符合权重 30 : 14 : 5 : 1）。
3. 往 `resources/data/` 里加一个 `.tres`，重启后也能掉出来（不写死 4 件）。
4. 起始未加载时点按钮不报错。

### 知识点

`class_name` + `extends Resource`、`@export` 与枚举在 `.tres` 里的表现、`DirAccess` 扫描、`ResourceLoader.load`、权重随机算法、`RichTextLabel.append_text` + BBCode 颜色。

> `resources/item_data.gd` 已写好；`resources/data/*.tres` 是纯文本，打开看看 `rarity = 3` 是怎么对应枚举的。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V12-1 | `scripts/main.gd` `_ready` | `DirAccess` 遍历目录 → 筛 `.tres` → `ResourceLoader.load(...) as ItemData` 收进 `items` → 清 `hint` |
| V12-2 | `_on_kill_pressed` | 权重随机抽一件 → `_log_drop(picked)` |

### 容易踩的坑

- 权重随机写成 `randi() % items.size()`：变成等概率，传说满地掉。
- 累加权重用 `int`：`drop_weight` 是 `float`，会被截断成 0。
- `get_next()` 循环忘了 `list_dir_end()`。
- `as ItemData` 依赖 `class_name ItemData`，删掉就全是 `null`。
- BBCode 颜色写成 `#RRGGBBAA` 却传了 `Color.to_html(true)`（带 alpha），视觉上偏淡。

**参考**：`bitbrain/pandora`（Godot 4 RPG 数据管理）、`don-tnowe/godot-wyvernbox-inventory`（带稀有度的物品系统）
