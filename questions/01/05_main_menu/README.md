# 第 05 题：主菜单与场景切换（05_main_menu）

> 期：`01` ｜ 出题范围：`questions/L2-game-ui.md` ｜ [返回题目索引](../../index.md)

**场景**：游戏启动进主菜单：标题 + 「开始游戏 / 继续游戏 / 退出」。点开始，画面淡出后进入关卡场景；关卡里按 Esc 回主菜单。

**工程**：`questions/01/05_main_menu/`　**难度**：★★☆☆☆

## 做成什么样

1. 三个按钮能点：开始 → 淡出 0.35 秒 → 进入 `game.tscn`。
2. 没有存档时「继续游戏」是**灰色不可点**，底部提示说明原因。
3. 点「退出」，程序真的退出。
4. 进关卡后按 Esc 能回主菜单，且回来后主体结构正常。
5. 连点两次「开始」不会切两次场景（不会报错）。

## 知识点

`Button.pressed.connect`、`get_tree().change_scene_to_file()`、`Tween` + `await tw.finished`、`FileAccess.file_exists` 判断存档、`get_tree().quit()`。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V05-1 | `scripts/main.gd` `_ready` | 三个按钮各自 `connect` 到对应回调 |
| V05-2 | 同上 | `continue_button.disabled = not FileAccess.file_exists(SAVE_FILE)`，并把原因写进 `hint` |
| V05-3 | `_on_start_pressed` | 防重入 → Tween 把 `fade.color:a` 拉到 1 → `await` → `change_scene_to_file(GAME_SCENE)` |
| V05-4 | `_on_quit_pressed` | `get_tree().quit()` |

> 文件里 `_go_to_game()` 是**写好的同款实现**，你可以对照它写 V05-3，但别直接复制粘贴——先想清楚 `await` 在这里等的是什么。

## 容易踩的坑

- `change_scene_to_file` 是**延迟**生效的（当前帧结束后才换），紧接着写 `await` 之后的代码还在旧场景上跑。
- 淡出层 `Fade` 忘了设 `mouse_filter = IGNORE`：淡入后挡住所有点击。
- 用 `Button.visible = false` 代替 `disabled`：布局会跳一下。
- 连点开始：两次 `change_scene` 排队，第二次找不到场景就报错。

**参考**：`HarmonyHoney/CandyWrapper`（街机平台游戏的场景流）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 三个按钮可见，标题正常 |
| 2 | **无存档时**「继续游戏」是灰的，底部提示说明了原因 |
| 3 | 点「开始游戏」：画面淡黑 → 进入关卡场景；连点两次不报错 |
| 4 | 关卡里按 Esc 回到主菜单，菜单仍可用 |
| 5 | 点「退出」，程序结束（窗口关闭） |
