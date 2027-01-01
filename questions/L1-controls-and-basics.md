# L1 · 手感与基础（第 01~04 题）

这一层解决「角色怎么动、东西怎么被捡起来、子弹怎么飞、挨打怎么有反馈」。四个题都是**能跑但残**的状态：按 F5 会看到画面、角色或按钮，但核心逻辑没接上。

参考对象：`godot-demo-projects/2d/kinematic_character`、`2d/dodge_the_creeps`、`SakuyaCN/TowDownGame`、`HarmonyHoney/CandyWrapper`（仓库地址见 `references.md`）。

---

## 第 01 题：平台跳跃手感（01_platformer_move）

**场景**：横版关卡，三层浮空平台 + 地面。方块角色要能左右跑、跳上平台、掉下去自动回出生点。

**工程**：`questions/01/01_platformer_move/`　**难度**：★★☆☆☆

### 做成什么样

1. 角色受重力往下落，站在地面上不动（不是悬空也不是匀速漂）。
2. `←/→` 左右跑；松键立刻停。
3. `空格` 跳一次；**按住空格不会连续起跳**；在空中按空格无效。
4. 跳上第二层、第三层平台都站得住。
5. 跳出地图掉到屏幕下方 → 回到出生点。

### 知识点

`CharacterBody2D`、`velocity`、`move_and_slide()`、`Input.get_axis()`、`is_on_floor()`、`Input.is_action_just_pressed`、像素/秒 与 delta 的关系。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V01-1 | `scripts/player.gd` `_physics_process` | 加重力：`velocity.y += GRAVITY * delta` |
| V01-2 | 同上 | 水平：`Input.get_axis("ui_left","ui_right") * SPEED` 赋给 `velocity.x` |
| V01-3 | 同上 | 跳跃：`is_action_just_pressed("ui_accept") and is_on_floor()` 时 `velocity.y = JUMP_VELOCITY` |

**进阶（自己加）**：可变跳跃高度（松键时把 `velocity.y` 截断一半）、土狼时间（离开平台 0.1 秒内仍可跳）。

### 容易踩的坑

- 用 `position.x += ...` 代替 `velocity.x`：能走，但 `is_on_floor()` 失效、会穿平台。
- 用 `is_action_pressed` 判跳跃：按住就一路连跳。
- 忘了 `velocity.y` 有上限：长按跳跃时会「原地抖」。
- `move_and_slide()` 写在重力之前：这一帧的落地判定用的是上一帧状态，脚下会打滑。

**参考**：`godot-demo-projects/2d/kinematic_character`、`HarmonyHoney/CandyWrapper`

---

## 第 02 题：收集金币 + 程序化音效（02_coin_collect）

**场景**：俯视小房间，5 枚金币在转。角色走过去吃掉，金币消失、响一声「叮」、HUD 计数 +1；吃完显示完成。

**工程**：`questions/01/02_coin_collect/`　**难度**：★★☆☆☆

### 做成什么样

1. 走近金币，金币消失，HUD 变 `金币：1 / 5`。
2. 每次吃到都响一声（音高可以一样）。
3. 同一枚金币只算一次。
4. 5 枚吃完，底部出现「全部收集完成！」。

### 知识点

`Area2D` + `body_entered`、`Callable.bind()`、`is_in_group()`、`queue_free()`、`AudioStreamPlayer.play()`、代码合成 `AudioStreamWAV`。

> `scripts/sfx.gd` **已实现**：用正弦波 + 衰减包络合成一个短音。读一遍，这是「没有素材也能出声」的常用手段。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V02-1 | `scripts/main.gd` `_ready` | 遍历 `%Coins` 的子节点，把每枚的 `body_entered` 连到 `_on_coin_body_entered`，用 `.bind(coin)` 带上金币本身 |
| V02-2 | `_on_coin_body_entered` | 判玩家（`is_in_group("player")`）、判 `coin.collected`；播放 `$Player/Bell`（`stream = Sfx.beep(1046.0)`）、`coin.queue_free()`、`collected += 1`、调 `_refresh_ui()` |
| V02-3 | `_refresh_ui` | 刷新计数文字；满 5 时显示完成提示 |

### 容易踩的坑

- 用 `area_entered`：玩家是 `CharacterBody2D`，必须用 `body_entered`。
- 不判 `collected`：站在金币上每帧触发，一次吃出 60 分。
- `queue_free()` 之后同帧又访问该金币 → `previously freed`。
- 忘了 `add_to_group("player")`（玩家脚本里已加，别删）。

**参考**：`godot-demo-projects/2d/dodge_the_creeps`（Area2D + 信号的经典结构）

---

## 第 03 题：俯视射击（03_bullet_shoot）

**场景**：俯视射击。方向键移动并改变朝向，按住空格连发，子弹飞向朝向，打中右侧 3 个红色靶子会闪白。

**工程**：`questions/01/03_bullet_shoot/`　**难度**：★★☆☆☆

### 做成什么样

1. 按住空格：以固定射速（约 0.18 秒一发）连续射出子弹，**不是每帧一发**。
2. 子弹从枪口（`Marker2D`）出来，朝角色朝向飞，1.2 秒后自动消失。
3. 子弹飞过靶子时不报错（打在靶子上要能命中）。
4. 子弹不跟着角色旋转（子弹是场景里的独立对象）。

### 知识点

`preload` + `instantiate()`、`add_child()` 挂到哪一层、`Timer` 做冷却、`Marker2D` 当枪口、`Area2D` 的 `area_entered` vs `body_entered`、`queue_free`。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V03-1 | `scripts/player.gd` `_ready` | 冷却 Timer 的初始化 + `cooldown.timeout.connect(...)` |
| V03-2 | `_physics_process` | 空格 + `cooldown.is_stopped()` 时调 `_shoot()` |
| V03-3 | `_shoot` | 实例化子弹、设 `direction`/位置/旋转、`get_parent().add_child()`、`cooldown.start()` |
| V03-4 | `scripts/bullet.gd` `_process` | 让子弹沿 `direction` 前进 |

### 容易踩的坑

- 把子弹 `add_child` 到玩家身上：子弹会跟着玩家转，看起来像「绕着人飞」。
- 冷却写成 `if Input.is_action_pressed(...)` 直接开火：60 帧/秒 = 每秒 60 发。
- 子弹不设生命周期：飞出屏幕后一直留在场景树，几千个对象后开始卡。
- 靶子是 `Area2D`，子弹也是 `Area2D` → 命中用 `area_entered`；`body_entered` 永远不会触发。

**参考**：`SakuyaCN/TowDownGame`（俯视射击）、`godot-demo-projects/2d/dodge_the_creeps`

---

## 第 04 题：受击反馈三件套（04_hit_feedback）

**场景**：玩家有 3 格血。按空格「挨一下」：血量格变暗、屏幕四周泛红后淡出、镜头抖一下。三样都要有，才叫「打击感」。

**工程**：`questions/01/04_hit_feedback/`　**难度**：★★★☆☆

### 做成什么样

1. 左上角有 3 个红色血格（代码生成，不是场景里摆的）。
2. 每次受击，最右边一格变暗灰。
3. 受击瞬间屏幕四周出现红色暗角，0.4 秒内平滑消失（不是硬切）。
4. 受击瞬间画面抖一下，很快回正。
5. 血量为 0 时提示文字变化（本题不判死亡）。

### 知识点

代码 `new()` + `add_child` 生成 UI、`ShaderMaterial.set_shader_parameter`、`tween_method` 驱动参数、`Camera2D.offset`、`_unhandled_input`。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V04-1 | `scripts/main.gd` `_unhandled_input` | `event.is_action_pressed("ui_accept")` → `_take_damage()` |
| V04-2 | `_take_damage` | 扣血、刷新血格、调 `_flash()`、把 `shake` 设成 14 |
| V04-3 | `shaders/damage.gdshader` `fragment()` | 算到中心的距离，`smoothstep` 只让边缘出现红色，alpha 乘 `intensity` |
| V04-4 | `_flash` | 把 `intensity` 设 1.0，再用 Tween 在 0.45 秒内回 0 |

### 容易踩的坑

- 着色器里 `COLOR = vec4(1,0,0,intensity)`：整屏全红，不是「暗角」。
- `set_shader_parameter` 传的是 `Color` 而不是 `float`：参数类型对不上，静默无效。
- `tween_method` 的 Callable 里每帧 `new` 一个 ShaderMaterial → 参数改了但画面不变。
- 镜头抖动没有衰减：画面一直抖。
- 血格用 `size` 而不是 `custom_minimum_size`：在 HBox 里会被压扁。

**参考**：`gdquest-demos/godot-4-new-features`（相机/着色器示例）、`godot-demo-projects/2d/dodge_the_creeps`
