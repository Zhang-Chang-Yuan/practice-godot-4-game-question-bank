# 第 03 题：俯视射击（03_bullet_shoot）

> 期：`01` ｜ 出题范围：`questions/L1-controls-and-basics.md` ｜ [返回题目索引](../../index.md)

**场景**：俯视射击。方向键移动并改变朝向，按住空格连发，子弹飞向朝向，打中右侧 3 个红色靶子会闪白。

**工程**：`questions/01/03_bullet_shoot/`　**难度**：★★☆☆☆

## 做成什么样

1. 按住空格：以固定射速（约 0.18 秒一发）连续射出子弹，**不是每帧一发**。
2. 子弹从枪口（`Marker2D`）出来，朝角色朝向飞，1.2 秒后自动消失。
3. 子弹飞过靶子时不报错（打在靶子上要能命中）。
4. 子弹不跟着角色旋转（子弹是场景里的独立对象）。

## 知识点

`preload` + `instantiate()`、`add_child()` 挂到哪一层、`Timer` 做冷却、`Marker2D` 当枪口、`Area2D` 的 `area_entered` vs `body_entered`、`queue_free`。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V03-1 | `scripts/player.gd` `_ready` | 冷却 Timer 的初始化 + `cooldown.timeout.connect(...)` |
| V03-2 | `_physics_process` | 空格 + `cooldown.is_stopped()` 时调 `_shoot()` |
| V03-3 | `_shoot` | 实例化子弹、设 `direction`/位置/旋转、`get_parent().add_child()`、`cooldown.start()` |
| V03-4 | `scripts/bullet.gd` `_process` | 让子弹沿 `direction` 前进 |

## 容易踩的坑

- 把子弹 `add_child` 到玩家身上：子弹会跟着玩家转，看起来像「绕着人飞」。
- 冷却写成 `if Input.is_action_pressed(...)` 直接开火：60 帧/秒 = 每秒 60 发。
- 子弹不设生命周期：飞出屏幕后一直留在场景树，几千个对象后开始卡。
- 靶子是 `Area2D`，子弹也是 `Area2D` → 命中用 `area_entered`；`body_entered` 永远不会触发。

**参考**：`SakuyaCN/TowDownGame`（俯视射击）、`godot-demo-projects/2d/dodge_the_creeps`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 按住空格，子弹以肉眼可见的间隔（约每秒 5 发）连续射出，不是每帧一发 |
| 2 | 子弹从角色朝向那一侧飞出，不会「绕着角色转」 |
| 3 | 子弹飞 1 秒多后自行消失（不会越积越多） |
| 4 | 子弹打到红色靶子：靶子闪白，不报错 |
| 5 | 改朝向再射，子弹跟着新方向飞 |
