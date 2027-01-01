# 第 15 题：3D 第一人称射击（15_fps_3d）

> 期：`01` ｜ 出题范围：`questions/L4-advanced-gameplay.md` ｜ [返回题目索引](../../index.md)

**场景**：3D 房间，地面上摆着 3 个灰色方块靶。WASD 走、鼠标转视角、左键/空格开枪（屏幕中心射线），打中的靶子会闪橙色，左上角显示命中总数。

**工程**：`questions/01/15_fps_3d/`　**难度**：★★★★☆

## 做成什么样

1. 启动后鼠标被捕获（隐藏并锁定）。
2. 移动鼠标：视角左右转（整个人转）、上下看（只转相机），**抬头到顶也不会翻跟头**。
3. WASD：相对当前朝向移动；不会飞起来，也不会掉进地板。
4. 对着靶子开枪：靶子闪橙、左上角计数 +1。
5. 对着空地开枪：什么都不发生，不报错。
6. 点鼠标左键可以切换「捕获/释放」鼠标（默认已实现，方便你切出去）。

## 知识点

`CharacterBody3D` + `Camera3D`、`rotate_y` 与 `camera.rotate_x` 的分工、`clampf` 限制俯仰、`transform.basis * Vector3(input.x, 0, input.y)`、`Input.mouse_mode`、`project_ray_origin/normal`、`PhysicsRayQueryParameters3D` + `intersect_ray`、`hit.get("collider")`。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V15-1 | `scripts/player.gd` `_unhandled_input` | 鼠标移动：`rotate_y(-dx * sens)`、`camera.rotate_x(-dy * sens)`、把 `camera.rotation.x` 夹在 ±85° |
| V15-2 | `_physics_process` | 用 `transform.basis` 把 2D 输入转成 3D 方向，赋 `velocity.x/z`，加重力，`move_and_slide()` |
| V15-3 | `_shoot` | 屏幕中心 → `project_ray_origin/normal` → 乘 100 → `intersect_ray` → `collider` 在 `target` 组则 `hit()` |

## 容易踩的坑

- 俯仰也加在人物身上：整个身体后仰，走起来像滑冰。左右转身体、上下只转相机。
- 忘了 `clampf`：视角越过 90° 会翻转。
- 射线只投 1 米（不乘长度）：贴脸也打不到。
- 用 `hit["collider"]`：没打中时 `hit` 是空字典，直接索引报错。用 `.get()`。
- 靶子只有 `MeshInstance3D` 没有 `CollisionShape3D`：射线穿过它。
- `velocity.y` 不减：人物浮空；减太多：掉出地板（地面要有 `StaticBody3D` + 碰撞）。

**参考**：`Whimfoome/godot-FirstPersonStarter`（Godot 4 FPS 控制器模板）、`godot-demo-projects/3d/kinematic_character`、`3d/platformer`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 进入后鼠标被捕获，鼠标一动视角跟着转 |
| 2 | 上下看能一直看到天花板/地板，但**不会翻跟头** |
| 3 | WASD 沿当前朝向前后左右走，不会飘在空中或穿过地面 |
| 4 | 准星对准灰色方块开枪：方块闪橙，左上角「命中总数」+1 |
| 5 | 对准空地开枪：无反应、不报错 |
| 6 | 点左键可切换鼠标捕获/释放（切出去再切回来视角正常） |
