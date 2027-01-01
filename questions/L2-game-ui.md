# L2 · 游戏 UI（第 05~08 题）

游戏 UI 和普通软件界面不一样：要能暂停世界、要拖得动、要一句一句往外蹦字、还要记住玩家的设置。四道题分别对应：**主菜单 / 背包拖放 / 对话 / 暂停设置**。

参考：`HarmonyHoney/CandyWrapper`、`godot-demo-projects/gui/drag_and_drop`、`hohfchns/DialogueQuest`、`Whimfoome/godot-FirstPersonStarter`。

---

## 第 05 题：主菜单与场景切换（05_main_menu）

**场景**：游戏启动进主菜单：标题 + 「开始游戏 / 继续游戏 / 退出」。点开始，画面淡出后进入关卡场景；关卡里按 Esc 回主菜单。

**工程**：`questions/01/05_main_menu/`　**难度**：★★☆☆☆

### 做成什么样

1. 三个按钮能点：开始 → 淡出 0.35 秒 → 进入 `game.tscn`。
2. 没有存档时「继续游戏」是**灰色不可点**，底部提示说明原因。
3. 点「退出」，程序真的退出。
4. 进关卡后按 Esc 能回主菜单，且回来后主体结构正常。
5. 连点两次「开始」不会切两次场景（不会报错）。

### 知识点

`Button.pressed.connect`、`get_tree().change_scene_to_file()`、`Tween` + `await tw.finished`、`FileAccess.file_exists` 判断存档、`get_tree().quit()`。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V05-1 | `scripts/main.gd` `_ready` | 三个按钮各自 `connect` 到对应回调 |
| V05-2 | 同上 | `continue_button.disabled = not FileAccess.file_exists(SAVE_FILE)`，并把原因写进 `hint` |
| V05-3 | `_on_start_pressed` | 防重入 → Tween 把 `fade.color:a` 拉到 1 → `await` → `change_scene_to_file(GAME_SCENE)` |
| V05-4 | `_on_quit_pressed` | `get_tree().quit()` |

> 文件里 `_go_to_game()` 是**写好的同款实现**，你可以对照它写 V05-3，但别直接复制粘贴——先想清楚 `await` 在这里等的是什么。

### 容易踩的坑

- `change_scene_to_file` 是**延迟**生效的（当前帧结束后才换），紧接着写 `await` 之后的代码还在旧场景上跑。
- 淡出层 `Fade` 忘了设 `mouse_filter = IGNORE`：淡入后挡住所有点击。
- 用 `Button.visible = false` 代替 `disabled`：布局会跳一下。
- 连点开始：两次 `change_scene` 排队，第二次找不到场景就报错。

**参考**：`HarmonyHoney/CandyWrapper`（街机平台游戏的场景流）

---

## 第 06 题：背包拖放（06_inventory_grid）

**场景**：4×4 行囊格，里面散落 5 件装备。把物品拖到空格 = 移动；拖到已有物品的格 = 交换；拖到自己身上 = 无效。

**工程**：`questions/01/06_inventory_grid/`　**难度**：★★★☆☆

### 做成什么样

1. 按住物品拖动：鼠标下跟着一个文字预览（显示物品名）。
2. 拖到别的格子时，目标格有系统高亮（`_can_drop_data` 返回 true 才有）。
3. 放到空格：物品移过去，原格变空。
4. 放到有物品的格：两格交换。
5. 拖回自己：不报错、不变化。
6. 鼠标悬停 0.5 秒以上，显示物品名提示。

### 知识点

Control 的三个拖放虚函数、`set_drag_preview()`、`Variant` 传参、`_get_tooltip`、`PanelContainer` + 子节点叠放。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V06-1 | `scripts/slot.gd` `_get_drag_data` | 空格返回 `null`；否则造一个 `Label` 预览、`set_drag_preview()`、返回带 `from` 和 `item` 的字典 |
| V06-2 | `_can_drop_data` | `data` 是字典且含 `item`、且 `from != self` 才返回 true |
| V06-3 | `_drop_data` | 交换两格的 `item` 并各自 `set_item()` |

### 容易踩的坑

- `_get_drag_data` 返回 `self` 而不是字典：`_drop_data` 里拿不到物品数据。
- `_can_drop_data` 恒返回 true：拖回自己也能放，物品变两份（同一字典引用被两边持有）。
- 直接 `item = data["item"]` 而不判空：空字典拖过去，目标格图标变空白但没清 `name_label`（`set_item` 里已处理，别绕过它）。
- 拖放要求节点 `mouse_filter` 为 `STOP`（默认就是）；把 PanelContainer 的 filter 改成 IGNORE 就拖不动了。

**参考**：`godot-demo-projects/gui/drag_and_drop`（官方拖放 demo）、`don-tnowe/godot-wyvernbox-inventory`

---

## 第 07 题：对话系统（07_dialogue_box）

**场景**：一段带分支的剧情（技师让你选「坐升降梯」还是「爬维修井」），文本要逐字打出来；有分支时出现选项按钮；打完最后一句显示结束。

**工程**：`questions/01/07_dialogue_box/`　**难度**：★★★☆☆

### 做成什么样

1. 启动就显示第一句，**一个字一个字**往外蹦（约 28 字/秒）。
2. 打字过程中按空格/点鼠标：**立刻显示整句**（跳过动画），再按一次才进下一句。
3. 遇到有选项的节点：打完字后出现两个按钮，点哪个走哪个分支。
4. 分支走完到 `next` 为空的节点：显示「对话结束」。
5. 数据来自 `res://data/dialogue.json`，改 JSON 加一句就能生效（不写死）。

### 知识点

`FileAccess` + `JSON.parse_string`、`RichTextLabel.visible_ratio`、`Tween` 时长按字数算、`_unhandled_input`、动态 `Button`、状态位（`typing`）。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V07-1 | `scripts/dialogue.gd` `_ready` | 读 JSON、判空、取 `start` 并 `_show_node()` |
| V07-2 | `_show_node` | `text = 节点文本`、`visible_ratio = 0`、Tween 到 1（时长 = 字数 / 28）、结束后 `typing = false` 并显示选项 |
| V07-3 | `_unhandled_input` | 空格/点击：打字中→直接显示全文；没在打字且无选项→跳 `next` |
| V07-4 | `_on_choice_pressed` | `_show_node(choice["next"])` |

### 容易踩的坑

- 用 `text_label.text += 一个字` 做打字机：`RichTextLabel` 每帧重排，字多了会卡；用 `visible_ratio`。
- 打字没结束就允许点选项：玩家没读完就跳走（所以选项要等 `typing == false` 再生成）。
- `JSON.parse_string` 失败返回 `null`，不判空 → 下一行崩。
- 有选项的节点也允许空格推进：会绕过选择直接跳过。

**参考**：`hohfchns/DialogueQuest`（Godot 4 对话系统）、`godot-demo-projects/2d/role_playing_game`

---

## 第 08 题：暂停与设置（08_pause_settings）

**场景**：关卡里按 Esc 弹出暂停面板：音量滑条、全屏开关、继续、保存并退出。设置要能记住，下次进来还是上次的值。

**工程**：`questions/01/08_pause_settings/`　**难度**：★★★☆☆

### 做成什么样

1. 按 Esc：世界停住（玩家不能动），面板出现；再按 Esc 或点「继续」恢复。
2. 拖音量滑条 → 标签实时显示百分比，且设置**立即生效**（`AudioServer` 主音量变化）。
3. 勾「全屏」→ 窗口真的切换全屏/窗口模式。
4. 关闭程序再开：音量和全屏状态保持上次的设置。
5. 暂停时点面板上的按钮有反应（不是「菜单点不动」）。

### 知识点

`get_tree().paused`、`process_mode`（`WHEN_PAUSED` / `ALWAYS` / `INHERIT`）、`AudioServer.set_bus_volume_db` + `linear_to_db`、`DisplayServer.window_set_mode`、`set_value_no_signal` / `set_pressed_no_signal`（避免读设置时触发回调）。

### TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V08-1 | `scripts/main.gd` `_ready` | `_load_settings()` + 应用音量 + 用 no_signal 设全屏勾选 |
| V08-2 | `_unhandled_input` | Esc → `_set_paused(not get_tree().paused)` |
| V08-3 | `_set_paused` | 设 `get_tree().paused` 与面板可见性 |
| V08-4 | `_on_fullscreen_toggled` | 调 `DisplayServer.window_set_mode`，然后 `_save_settings()` |

### 容易踩的坑

- 只 `visible = false` 不设 `paused`：世界还在跑，怪物照样打你。
- 面板 `process_mode` 没设 → 暂停后按钮全点不动（这是本题第一大坑）。
- 读设置时用 `value = x` 而不是 `set_value_no_signal(x)`：会触发 `value_changed`，把「读」变成「写」。
- 音量 0 时分贝是 `-inf`：要先 `clampf` 再 `linear_to_db`，并用 `set_bus_mute` 处理静音。

**参考**：`Whimfoome/godot-FirstPersonStarter`（FPS 模板的设置面板）、`godot-demo-projects/gui/control_gallery`
