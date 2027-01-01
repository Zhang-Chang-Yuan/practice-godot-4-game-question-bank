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

| 期 | # | 工程目录 | 类型 | 难度 | TODO |
| --- | --- | --- | --- | --- | --- |
| 01 | 01 | `questions/01/01_platformer_move` | 2D 平台跳跃 | ★★☆☆☆ | 3 |
| 01 | 02 | `questions/01/02_coin_collect` | 收集/拾取 | ★★☆☆☆ | 3 |
| 01 | 03 | `questions/01/03_bullet_shoot` | 俯视射击 | ★★☆☆☆ | 4 |
| 01 | 04 | `questions/01/04_hit_feedback` | 受击反馈（HUD+着色器+镜头） | ★★★☆☆ | 4 |
| 01 | 05 | `questions/01/05_main_menu` | 主菜单/场景切换 | ★★☆☆☆ | 4 |
| 01 | 06 | `questions/01/06_inventory_grid` | 背包拖放 | ★★★☆☆ | 3 |
| 01 | 07 | `questions/01/07_dialogue_box` | 对话系统 | ★★★☆☆ | 4 |
| 01 | 08 | `questions/01/08_pause_settings` | 暂停与设置 | ★★★☆☆ | 4 |
| 01 | 09 | `questions/01/09_game_manager` | 全局管理器 | ★★★☆☆ | 4 |
| 01 | 10 | `questions/01/10_enemy_fsm` | 敌人 AI 状态机 | ★★★★☆ | 3 |
| 01 | 11 | `questions/01/11_save_slots` | 多存档槽 | ★★★☆☆ | 4 |
| 01 | 12 | `questions/01/12_item_resource` | 物品资源与掉落 | ★★★☆☆ | 2 |
| 01 | 13 | `questions/01/13_astar_dungeon` | 地牢寻路 | ★★★★☆ | 3 |
| 01 | 14 | `questions/01/14_tower_defense` | 塔防 | ★★★★☆ | 3 |
| 01 | 15 | `questions/01/15_fps_3d` | 3D 第一人称 | ★★★★☆ | 3 |
| 01 | 16 | `questions/01/16_rhythm_game` | 节奏判定 | ★★★★☆ | 3 |
| 01 | 17 | `questions/01/17_boss_fight` | Boss 战（综合） | ★★★★★ | 4 |

**TODO 合计 58 处。** 当前 17 题全部归入第 01 期；出题范围在 `questions/`，每题具体题面与自查锚点在 `questions/01/<题目>/README.md`。

---

## 三、目录

```
practice-godot-4-game-question-bank/
├─ README.md
├─ references.md             ← 16 个 GitHub 游戏仓库 + 官方文档（全部验证过 200）
├─ questions/                ← 题目根目录（questions 是期目录的父级）
│   ├─ 01/                   ← 第 01 期（当前 17 题全部归入本期）
│   │   ├─ 01_platformer_move/   ← 题目目录：README.md + Godot 工程
│   │   ├─ 02_coin_collect/
│   │   ├─ 03_bullet_shoot/
│   │   ├─ 04_hit_feedback/
│   │   ├─ 05_main_menu/
│   │   ├─ 06_inventory_grid/
│   │   ├─ 07_dialogue_box/
│   │   ├─ 08_pause_settings/
│   │   ├─ 09_game_manager/
│   │   ├─ 10_enemy_fsm/
│   │   ├─ 11_save_slots/
│   │   ├─ 12_item_resource/
│   │   ├─ 13_astar_dungeon/
│   │   ├─ 14_tower_defense/
│   │   ├─ 15_fps_3d/
│   │   ├─ 16_rhythm_game/
│   │   └─ 17_boss_fight/
│   ├─ index.md              ← 总索引
│   ├─ L1-controls-and-basics.md   ← 出题范围
│   ├─ L2-game-ui.md               ← 出题范围
│   ├─ L3-system-architecture.md   ← 出题范围
│   ├─ L4-advanced-gameplay.md     ← 出题范围
│   └─ L5-comprehensive.md         ← 出题范围
└─ tools/
    ├─ check-todos.sh
    └─ run-all.sh
```

> 目录层级为 `questions/<期>/<题目>/`：`questions/` 根目录只保留出题范围与总索引；每道题的具体内容（场景、要求、知识点、TODO 清单、易踩坑、自查锚点）放在该题目目录的 `README.md` 中。当前 17 题全部属于第 01 期；后续新增题目时，在 `questions/` 下新建下一期（如 `questions/02/`），或继续放入 `questions/01/`。

单个题目目录内部：

```
0X_xxx/
├─ README.md            本题题面 + TODO 清单 + 自查锚点
├─ project.godot
├─ scenes/*.tscn        场景（节点树/碰撞/UI 已搭好）
├─ scripts/*.gd         TODO 在这里
├─ shaders/*.gdshader   只有 04 有
├─ resources/           只有 12 有（自定义 Resource + .tres）
└─ data/                只有 07 有（剧情 JSON）
```

---

## 四、怎么用

1. Godot 项目管理器 → 导入 → 选 `questions/01/01_platformer_move/project.godot`（其他题目同理：`questions/期/题目文件夹/project.godot`）。
2. **先 F5 跑一遍**：功能是残的（敌人不动、按钮没反应），这就是你要补的地方。
3. 打开本题目录下的 `README.md`（如 `questions/01/01_platformer_move/README.md`）看题面与 TODO 清单，再打开 `scripts/*.gd` 搜 `TODO V01-1`。
4. 每补完一处，回游戏里对照本题 `README.md` 末尾「自查锚点」的现象验证。
5. 收尾：实现代码 + 删掉那行 TODO 注释和 `push_warning(...)`。

命令行：

```bash
godot --path questions/01/01_platformer_move                    # 玩
godot --headless --path questions/01/01_platformer_move --quit-after 40   # 冒烟（不开窗口）
bash tools/check-todos.sh                                       # 还剩多少 TODO
bash tools/run-all.sh /path/to/godot                            # 全部题目一起冒烟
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
questions/                     ← 出题范围与题目根目录
├─ index.md                    ← 总索引
├─ L1-controls-and-basics.md   ← 出题范围
├─ ...
├─ 01/                         ← 第 01 期（当前 17 题）
│  ├─ 01_platformer_move/
│  │  ├─ README.md             ← 本题具体内容 + 自查锚点
│  │  └─ project.godot
│  └─ ...
└─ 02/                         ← 后续新增的第 02 期
   ├─ 01_新题目/
   │  ├─ README.md
   │  └─ project.godot
   └─ 02_新题目/
```

- 当前 17 题全部归入 `questions/01/`。
- 新增一期：在 `questions/` 下创建下一个两位数字目录（如 `questions/02/`）。
- 新增一道题：在对应期目录下建题目文件夹；具体题面、TODO 清单、自查锚点写入该目录 `README.md`，Godot 工程也放在同一目录。
- 出题范围与总索引维护在 `questions/` 根目录（`index.md`、`L1...` 等文档）。
- `tools/check-todos.sh` 和 `tools/run-all.sh` 会自动扫描 `questions/01`–`questions/99` 中包含 `project.godot` 的题目文件夹。

祝顺利。
