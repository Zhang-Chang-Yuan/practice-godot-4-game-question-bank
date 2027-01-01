# 第 08 题：暂停与设置（08_pause_settings）

> 期：`01` ｜ 出题范围：`questions/L2-game-ui.md` ｜ [返回题目索引](../../index.md)

**场景**：关卡里按 Esc 弹出暂停面板：音量滑条、全屏开关、继续、保存并退出。设置要能记住，下次进来还是上次的值。

**工程**：`questions/01/08_pause_settings/`　**难度**：★★★☆☆

## 做成什么样

1. 按 Esc：世界停住（玩家不能动），面板出现；再按 Esc 或点「继续」恢复。
2. 拖音量滑条 → 标签实时显示百分比，且设置**立即生效**（`AudioServer` 主音量变化）。
3. 勾「全屏」→ 窗口真的切换全屏/窗口模式。
4. 关闭程序再开：音量和全屏状态保持上次的设置。
5. 暂停时点面板上的按钮有反应（不是「菜单点不动」）。

## 知识点

`get_tree().paused`、`process_mode`（`WHEN_PAUSED` / `ALWAYS` / `INHERIT`）、`AudioServer.set_bus_volume_db` + `linear_to_db`、`DisplayServer.window_set_mode`、`set_value_no_signal` / `set_pressed_no_signal`（避免读设置时触发回调）。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V08-1 | `scripts/main.gd` `_ready` | `_load_settings()` + 应用音量 + 用 no_signal 设全屏勾选 |
| V08-2 | `_unhandled_input` | Esc → `_set_paused(not get_tree().paused)` |
| V08-3 | `_set_paused` | 设 `get_tree().paused` 与面板可见性 |
| V08-4 | `_on_fullscreen_toggled` | 调 `DisplayServer.window_set_mode`，然后 `_save_settings()` |

## 容易踩的坑

- 只 `visible = false` 不设 `paused`：世界还在跑，怪物照样打你。
- 面板 `process_mode` 没设 → 暂停后按钮全点不动（这是本题第一大坑）。
- 读设置时用 `value = x` 而不是 `set_value_no_signal(x)`：会触发 `value_changed`，把「读」变成「写」。
- 音量 0 时分贝是 `-inf`：要先 `clampf` 再 `linear_to_db`，并用 `set_bus_mute` 处理静音。

**参考**：`Whimfoome/godot-FirstPersonStarter`（FPS 模板的设置面板）、`godot-demo-projects/gui/control_gallery`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 按 Esc：出现暂停面板；此时玩家**完全不动**（按住方向键也不动） |
| 2 | 面板上的按钮能点（不是「点不动」） |
| 3 | 拖音量条：标签实时变化（`音量：xx%`） |
| 4 | 勾选全屏：窗口变全屏；取消：回窗口 |
| 5 | 关掉重开：音量与全屏状态是上次的值，标签同步 |
| 6 | 再按 Esc 或点「继续」：面板消失，玩家能动 |
