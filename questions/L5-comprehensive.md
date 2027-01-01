# L5 · 综合（第 16~17 题）

前 15 题各练一块。这两题不再教你新 API，考的是**把学过的东西拼成一个能玩的循环**。

---

## 第 16 题：四键节奏游戏（16_rhythm_game）

**场景**：四条轨道的下落式节奏游戏。音符落到判定线时按 `D / F / J / K`，越准分越高；打完 24 个音符结算准确率。

**工程**：`01/questions/16_rhythm_game/`　**难度**：★★★★☆

### 玩法规则（题面给定，别改）

- 轨道 0/1/2/3 ↔ 按键 `D` / `F` / `J` / `K`；判定线 `y = 520`。
- 判定按「音符中心到判定线的距离」`d`：

| d（像素） | 结果 | 分数 | 连击 |
| --- | --- | --- | --- |
| ≤ 18 | PERFECT | 300 | +1 |
| ≤ 45 | GOOD | 150 | +1 |
| ≤ 80 | BAD | 50 | 归零 |
| > 80 未打 | MISS | 0 | 归零 |

- 音符下落速度 480 像素/秒；要在**提前 1 秒**生成，才有时间落到判定线。

### 做成什么样

1. 音符按谱面时间从上方落下，四条轨道颜色不同。
2. 卡在判定线按对应键：判定文字出现（PERFECT/GOOD/BAD），分数与连击更新。
3. 完全不打：音符越过判定线 80 像素后自动 MISS，连击断。
4. 连击 ≥ 2 时屏幕中间显示 `N COMBO`。
5. 24 个音符全部处理完：显示「总分 / 准确率 % / 最大连击」。
6. 同一个音符不会被判两次（也不会一次按键吃掉两个音符）。

### 知识点

按时间轴调度生成（`while CHART[i].t - 1.0 <= clock`）、按键事件（`InputEventKey.keycode`）、在一组节点里找「最近的那个」、状态位 `judged`、连击与准确率。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V16-1 | `scripts/main.gd` `_spawn_due_notes` | `while` 遍历谱面，把「时间 - 1 秒 ≤ clock」的音符全部实例化（设 `lane`、位置、颜色、`hit_time`） |
| V16-2 | `_hit_lane` | 在该轨道找未判定的最近音符 → 按距离分档调 `_judge_result()` → `queue_free()` |
| V16-3 | `_update_hud` | 刷新分数；连击 ≥ 2 时显示 `N COMBO` |

> `_judge_result()` 和 `_check_missed()` 已实现（计分、连击、MISS 自动判定都在这），你只要喂给它正确的判定结果。

### 容易踩的坑

- 用 `if` 而不是 `while` 生成：同一时刻两个音符只出一个。
- 生成时机算错（用 `<= clock` 而不是 `<= clock + 1.0`）：音符刚出现就已经在判定线下面了。
- 判定时遍历所有轨道：D 键打到了 J 轨道的音符。
- 判完不标 `judged`：一次按键连续吃两个音符，或者同一个音符被反复判。
- 距离用「音符顶部」而不是中心：判定整体偏 13 像素，PERFECT 变得极难。
- `event.keycode` 用 `event.physical_keycode` 混着判断：不同键盘布局下错位（本题统一用 `keycode`）。

**参考**：`bonjorno7/ExampleRhythmGame`（Godot 4.3 节奏游戏参考实现）、`godot-demo-projects/audio/bpm_sync`

---

## 第 17 题：Boss 战（17_boss_fight）

**场景**：俯视 Boss 战。你（绿色三角）WASD 移动、按住空格自动朝 Boss 射击；Boss 周期性放环形弹幕；血量降到一半进入二阶段（打得更勤、弹幕更密更快）；打空 Boss 血 = 胜利，被弹幕打空血 = 失败；最佳分数存盘。

**工程**：`01/questions/17_boss_fight/`　**难度**：★★★★★

**这是收官题**，把前面串了一遍：射击（03）、受击与 HUD（04）、暂停（08）、状态/阶段（10）、存档（11/17）、弹幕生成（14 的实例化套路）、结算界面（05 的 UI）。

### 做成什么样

1. Boss 血条在上方，玩家 HP 在左上；Boss 每隔约 1.8 秒放一圈弹幕。
2. 你的子弹打中 Boss：血条下降，Boss 闪一下（`take_damage` 已实现）。
3. Boss 血量 ≤ 50%：进入二阶段 —— 攻击间隔明显变短、每圈弹幕数量变多、弹速变快（**只切一次**）。
4. 你被弹幕打到：HP -1；HP 归 0 → 显示失败结算，游戏停住。
5. 打空 Boss 血 → 显示胜利结算，分数 = 存活帧数累积。
6. 结算的分数超过历史最佳 → 写入 `user://boss_best.json`；重开游戏最佳分还在。
7. 结算后按 `R` 能立刻重开（即使游戏已暂停）。

### 知识点

阶段阈值（只升不降）、`Timer` 驱动的攻击节奏、环形弹幕（`Vector2.RIGHT.rotated(angle)`）、`Area2D` 命中回调、`get_tree().paused` 与 `PROCESS_MODE_ALWAYS`、结算 + 存档。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V17-1 | `scripts/boss.gd` `take_damage` | 第一次跌破 50% 时 `phase = 2`、`attack_timer.wait_time = 1.0`、`ring_count = 20`（要注意别每次掉血都切） |
| V17-2 | `_on_attack_timer_timeout` | 按 `ring_count` 均匀算角度，实例化子弹、设 `direction`/`speed`（二阶段更快）、挂到父节点 |
| V17-3 | `scripts/main.gd` `game_over` | 防重入 → 写结算文字（含最佳分）→ 破纪录则 `_save_best` → `get_tree().paused = true` |
| V17-4 | `_load_best` | 读 `user://boss_best.json`，没有就 0，JSON 要判 `is Dictionary` |

### 容易踩的坑

- 阶段判断写成 `if hp <= max_hp * 0.5` 而没有 `if phase == 1`：每次掉血都重设 `wait_time`，Boss 永远打不出第二发。
- 弹幕角度用 `i * ring_count` 而不是 `TAU * i / ring_count`：所有子弹朝一个方向。
- 子弹挂到 Boss 身上：Boss 死了子弹跟着消失（看起来像「赢了就清屏」，其实是你挂错了）。
- 结算时只 `paused = true` 没设 `PROCESS_MODE_ALWAYS`：按 R 没反应，只能强杀进程。
- `_load_best` 里直接 `d["best"]`：文件被手动改坏时报错。
- 胜利/失败都调 `game_over` 却没防重入：Boss 死的那一帧被多颗子弹同时判定，弹出两遍结算。

**参考**：`SakuyaCN/TowDownGame`（俯视射击与 Boss 结构）、`godot-demo-projects/2d/dodge_the_creeps`（结算与重开）

---

## 做完之后

17 题全过，你手上就有了：一个能跑的 2D 平台/射击原型、一套完整游戏 UI（菜单/背包/对话/设置）、一个带状态机的敌人、一个塔防、一个 3D FPS 控制器、一个节奏玩法和一个 Boss 战。

继续往前走的三条路（超出本题库）：

1. **把 17 题拆成正式项目结构**：`Main` / `Level` / `Player` / `Enemy` / `HUD` 各自独立场景，用 `GameManager` + 信号通信，不再用一个大脚本串起来。
2. **给 01/03 加手感细节**：土狼时间、跳跃缓冲、屏幕震动、命中顿帧（`Engine.time_scale`）。
3. **给 14/16 加内容层**：塔的升级树、谱面编辑（把 `CHART` 改成从 `res://data/*.json` 读）。
