# 第 04 题：受击反馈三件套（04_hit_feedback）

> 期：`01` ｜ 出题范围：`questions/L1-controls-and-basics.md` ｜ [返回题目索引](../../index.md)

**场景**：玩家有 3 格血。按空格「挨一下」：血量格变暗、屏幕四周泛红后淡出、镜头抖一下。三样都要有，才叫「打击感」。

**工程**：`questions/01/04_hit_feedback/`　**难度**：★★★☆☆

## 做成什么样

1. 左上角有 3 个红色血格（代码生成，不是场景里摆的）。
2. 每次受击，最右边一格变暗灰。
3. 受击瞬间屏幕四周出现红色暗角，0.4 秒内平滑消失（不是硬切）。
4. 受击瞬间画面抖一下，很快回正。
5. 血量为 0 时提示文字变化（本题不判死亡）。

## 知识点

代码 `new()` + `add_child` 生成 UI、`ShaderMaterial.set_shader_parameter`、`tween_method` 驱动参数、`Camera2D.offset`、`_unhandled_input`。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V04-1 | `scripts/main.gd` `_unhandled_input` | `event.is_action_pressed("ui_accept")` → `_take_damage()` |
| V04-2 | `_take_damage` | 扣血、刷新血格、调 `_flash()`、把 `shake` 设成 14 |
| V04-3 | `shaders/damage.gdshader` `fragment()` | 算到中心的距离，`smoothstep` 只让边缘出现红色，alpha 乘 `intensity` |
| V04-4 | `_flash` | 把 `intensity` 设 1.0，再用 Tween 在 0.45 秒内回 0 |

## 容易踩的坑

- 着色器里 `COLOR = vec4(1,0,0,intensity)`：整屏全红，不是「暗角」。
- `set_shader_parameter` 传的是 `Color` 而不是 `float`：参数类型对不上，静默无效。
- `tween_method` 的 Callable 里每帧 `new` 一个 ShaderMaterial → 参数改了但画面不变。
- 镜头抖动没有衰减：画面一直抖。
- 血格用 `size` 而不是 `custom_minimum_size`：在 HBox 里会被压扁。

**参考**：`gdquest-demos/godot-4-new-features`（相机/着色器示例）、`godot-demo-projects/2d/dodge_the_creeps`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 左上角有 3 个红色血格 |
| 2 | 按一次空格：最右侧一格变灰 |
| 3 | 同一次受击：屏幕四周出现红色暗角并在 0.4 秒左右淡出（中心区域不变红） |
| 4 | 同一次受击：画面轻微抖动后回正 |
| 5 | 连按 4 次：血格全灰，提示文字变化，不再报错 |
