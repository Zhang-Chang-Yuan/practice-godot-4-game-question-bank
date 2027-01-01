# Godot 4.7 游戏实战题库（GDScript · 入门到精通 · 17 个独立游戏工程）

上一版是 ERP 业务场景，这一版**全部换成游戏题材**，参考对象也全部换成 **GitHub 上真实的 Godot 4 游戏项目**（见 `references.md`，链接逐个验证过）。

每个题目都是一个**独立、能直接 F5 运行**的 Godot 工程：场景搭好、节点摆好、非核心脚本写好，**核心实现处留 `TODO`**，由你自己补。

> 铁律：**不给答案、不给解析、不给运行结果**。只给题面 + 空实现 + 可观察的验收锚点。

---

## 一、环境

| 项 | 说明 |
| --- | --- |
| 引擎 | **Godot 4.7 stable**（本题库 17 个工程全部在 4.7 上无头跑过） |
| 下载 | https://github.com/godotengine/godot/releases/tag/4.7-stable |
| 语言 | GDScript |
| 素材 | **零外部素材**：所有画面用 `Polygon2D` / `ColorRect` / `_draw()` 生成；音效用代码合成 `AudioStreamWAV`（第 02 题） |

---

## 二、17 题一览

| 期 | # | 工程 | 类型 | 难度 | TODO |
| --- | --- | --- | --- | --- | --- |
| 01 | 01 | 01_platformer_move | 2D 平台跳跃 | ★★☆☆☆ | 3 |
| 01 | 02 | 02_coin_collect | 收集/拾取 | ★★☆☆☆ | 3 |
| 01 | 03 | 03_bullet_shoot | 俯视射击 | ★★☆☆☆ | 4 |
| 01 | 04 | 04_hit_feedback | 受击反馈（HUD+着色器+镜头） | ★★★☆☆ | 4 |
| 02 | 05 | 05_main_menu | 主菜单/场景切换 | ★★☆☆☆ | 4 |
| 02 | 06 | 06_inventory_grid | 背包拖放 | ★★★☆☆ | 3 |
| 02 | 07 | 07_dialogue_box | 对话系统 | ★★★☆☆ | 4 |
| 02 | 08 | 08_pause_settings | 暂停与设置 | ★★★☆☆ | 4 |
| 03 | 09 | 09_game_manager | 全局管理器 | ★★★☆☆ | 4 |
| 03 | 10 | 10_enemy_fsm | 敌人 AI 状态机 | ★★★★☆ | 3 |
| 03 | 11 | 11_save_slots | 多存档槽 | ★★★☆☆ | 4 |
| 03 | 12 | 12_item_resource | 物品资源与掉落 | ★★★☆☆ | 2 |
| 04 | 13 | 13_astar_dungeon | 地牢寻路 | ★★★★☆ | 3 |
| 04 | 14 | 14_tower_defense | 塔防 | ★★★★☆ | 3 |
| 04 | 15 | 15_fps_3d | 3D 第一人称 | ★★★★☆ | 3 |
| 05 | 16 | 16_rhythm_game | 节奏判定 | ★★★★☆ | 3 |
| 05 | 17 | 17_boss_fight | Boss 战（综合） | ★★★★★ | 4 |

**TODO 合计 58 处。** 每期题面在对应期目录的 `README.md`，验收标准在 `questions/self-check-anchors.md`。

---

## 三、目录

```
practice-godot-4-game-question-bank/
├─ README.md
├─ references.md             ← 16 个 GitHub 游戏仓库 + 官方文档（全部验证过 200）
├─ 01/                       ← 第 01 期（第 01~04 题）
│   ├─ README.md             ← 本期题面
│   ├─ 01_platformer_move/
│   ├─ 02_coin_collect/
│   ├─ 03_bullet_shoot/
│   └─ 04_hit_feedback/
├─ 02/                       ← 第 02 期（第 05~08 题）
│   ├─ README.md
│   ├─ 05_main_menu/
│   ├─ 06_inventory_grid/
│   ├─ 07_dialogue_box/
│   └─ 08_pause_settings/
├─ 03/                       ← 第 03 期（第 09~12 题）
│   ├─ README.md
│   ├─ 09_game_manager/
│   ├─ 10_enemy_fsm/
│   ├─ 11_save_slots/
│   └─ 12_item_resource/
├─ 04/                       ← 第 04 期（第 13~15 题）
│   ├─ README.md
│   ├─ 13_astar_dungeon/
│   ├─ 14_tower_defense/
│   └─ 15_fps_3d/
├─ 05/                       ← 第 05 期（第 16~17 题）
│   ├─ README.md
│   ├─ 16_rhythm_game/
│   └─ 17_boss_fight/
├─ questions/
│   ├─ index.md              ← 全部题目索引
│   └─ self-check-anchors.md ← 全部题目验收锚点
└─ tools/
    ├─ check-todos.sh
    └─ run-all.sh
```

> 期目录统一使用两位数字 `01`–`99`；每期内每个题目一个独立文件夹（当前每题就是一个可 F5 运行的 Godot 工程）。后续新增题目时，直接新建下一期（如 `06/`）或在已有期中增加题目文件夹，并在该期 `README.md` 与 `questions/index.md` 登记。

单个工程内部：

```
0X_xxx/
├─ project.godot
├─ scenes/*.tscn        场景（节点树/碰撞/UI 已搭好）
├─ scripts/*.gd         TODO 在这里
├─ shaders/*.gdshader   只有 04 有
├─ resources/           只有 12 有（自定义 Resource + .tres）
└─ data/                只有 07 有（剧情 JSON）
```

---

## 四、怎么用

1. Godot 项目管理器 → 导入 → 选 `01/01_platformer_move/project.godot`（其他题目同理：`期/题目文件夹/project.godot`）。
2. **先 F5 跑一遍**：功能是残的（敌人不动、按钮没反应），这就是你要补的地方。
3. 打开对应期的 `README.md`（如 `01/README.md`）看本题要求，再打开 `scripts/*.gd` 搜 `TODO V01-1`。
4. 每补完一处，回游戏里对照 `questions/self-check-anchors.md` 的现象验证。
5. 收尾：实现代码 + 删掉那行 TODO 注释和 `push_warning(...)`。

命令行：

```bash
godot --path 01/01_platformer_move                    # 玩
godot --headless --path 01/01_platformer_move --quit-after 40   # 冒烟（不开窗口）
bash tools/check-todos.sh                             # 还剩多少 TODO
bash tools/run-all.sh /path/to/godot                  # 全部题目一起冒烟
```

---

## 五、"全方位"覆盖对照

这套题刻意不只在「写函数」上出题，节点、场景结构、GUI、信号、资源、着色器、3D、存档都在里面：

| 能力 | 落在哪几题 |
| --- | --- |
| 节点树与场景实例化 | 01、03、09、14 |
| 物理体（CharacterBody2D/3D） | 01、10、15 |
| 区域检测（Area2D） | 02、03、14、17 |
| 信号与解耦 | 02、03、09、10 |
| UI 容器与主题 | 04、05、06、11 |
| GUI 拖放（`_get_drag_data`） | 06 |
| JSON / 文件读写 | 05、07、08、11、17 |
| 自定义 Resource / .tres | 12 |
| 状态机（节点式） | 10 |
| A* 寻路 | 13 |
| 3D 场景 / 射线 | 15 |
| 着色器（canvas_item） | 04 |
| 动画（Tween） | 02、04、05、16 |
| 音效（程序合成） | 02 |
| 暂停 / process_mode | 08、17 |
| 计分与判定窗口 | 16、17 |

---

## 六、约定

- **不要改场景结构**。`%UniqueName`、信号挂载点、碰撞层都是题面的一部分，改坏了报 `Node not found: %Xxx`。
- `push_warning("TODO Vxx：...")` 出现在输出面板 = 这块还没做；做完删掉。
- 做完一题，输出面板应该是干净的（第 10 题的状态 `print` 除外）。
- 数据一律不入库：写死常量 / `res://data/*.json` / `user://` 存档。
- 允许查文档，`references.md` 里有直达链接（官方文档 + 同类游戏仓库源码）。

---

## 七、排错速查

| 现象 | 多半是 |
| --- | --- |
| `Node not found: %Xxx` | 改了节点名 / 删了 `unique_name_in_owner` |
| `Nonexistent function` | 方法名拼错或对象为 null（信号没连、`preload` 路径错） |
| 角色悬空不下落 / 穿墙 | 第 01 题：没加重力，或用 `position` 代替 `move_and_slide()` |
| 子弹打不中靶子 | 第 03 题：靶子是 `Area2D` → 用 `area_entered`，不是 `body_entered` |
| 暂停后菜单点不了 | 第 08 题：`process_mode` 没设 `WHEN_PAUSED/ALWAYS` |
| 第 10/12 题报 `Could not find type` | 命令行直接跑且没导入过；用编辑器开一次或跑 `run-all.sh` |
| 3D 里射线打不到东西 | 第 15 题：`project_ray_normal` 没乘长度，或目标没有 `CollisionShape3D` |

---

## 八、后续加题约定

```text
01/                  ← 第 01 期（两位数字，01–99）
├─ README.md         ← 本期题面
├─ 01_题目1/         ← 每道题一个文件夹，里面是独立 Godot 工程
└─ 02_题目2/
02/                  ← 第 02 期
├─ README.md
├─ 01_题目1/
└─ 02_题目2/
```

- 新增一期：创建下一个两位数字目录（如 `06/`），并在其中放 `README.md` 和本期题目文件夹。
- 新增一道题：在对应期目录下再建一个题目文件夹，保持独立 Godot 工程，方便单独 F5 运行。
- `tools/check-todos.sh` 和 `tools/run-all.sh` 会自动扫描 `01`–`99` 期下包含 `project.godot` 的题目文件夹。
- 登记题目时更新 `questions/index.md`；需要验收锚点时更新 `questions/self-check-anchors.md`。

祝顺利。
