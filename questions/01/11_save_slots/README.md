# 第 11 题：多存档槽（11_save_slots）

> 期：`01` ｜ 出题范围：`questions/L3-system-architecture.md` ｜ [返回题目索引](../../index.md)

**场景**：三个存档槽。点「模拟玩一会儿」推进度（时间/分数/关卡），可存到任意槽、读回来、删掉。每行要显示这个槽的**摘要**（第几关、多少分、多久、什么时候存的）。

**工程**：`questions/01/11_save_slots/`　**难度**：★★★☆☆

## 做成什么样

1. 三行槽位，初始都是「槽 N 空」。
2. 玩一会儿 → 点槽 1「保存」→ 该行变成摘要（含关数、分数、`mm:ss`、时间戳）。
3. 改变进度后点「读取」→ 顶部当前进度回到存档时的值。
4. 点「删除」→ 该行回到「空」，文件真的没了。
5. 三个槽互不影响；关掉程序重开，有存档的槽仍然显示摘要。

## 知识点

`user://` 文件命名约定（`slot_0.json`…）、`JSON.stringify(data, "\t")`、`FileAccess`/`DirAccess.remove_absolute`、`Time.get_datetime_string_from_system`、动态生成 UI 行、数据与展示分离。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V11-1 | `_on_save_pressed` | 复制进度 + 写 `saved_at` → 写文件（判 null）→ `_refresh_all()` |
| V11-2 | `_on_load_pressed` | 文件不存在提示；否则读 JSON 覆盖 `progress`（数字要 `int()`）→ 刷新 |
| V11-3 | `_on_delete_pressed` | 删文件 → `_refresh_all()` |
| V11-4 | `_refresh_all` | 三行文字：有存档显示摘要（含 `mm:ss`），无存档显示「空」 |

## 容易踩的坑

- 只存「当前进度」不存时间戳：列表里看不出哪个是新的。
- JSON 读回来数字是 `float`：`"%d" % seconds` 直接格式化会出错或显示 `90.000000`。
- 用 `FileAccess.open(path, WRITE)` 却忘了判 `null`（磁盘满/权限问题时会崩）。
- `_refresh_all` 写在保存回调里而不复用：删除后列表不更新。
- 存档路径写成 `res://`：导出后是只读的，必须 `user://`。

**参考**：`statico/godot-roguelike-example`（Roguelike 的进度存档）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 三行槽位，初始都显示空的提示 |
| 2 | 点「模拟玩一会儿」数次后保存到槽 1：槽 1 显示关数/分数/`mm:ss`/时间戳 |
| 3 | 再玩一会儿（进度变了）后读取槽 1：顶部进度回到存档时的数值 |
| 4 | 槽 2 保存不同进度：两行摘要不同，互不覆盖 |
| 5 | 删除槽 1：该行回到空；重启程序后槽 2 的摘要还在 |
| 6 | `user://` 目录下能看到 `slot_0.json`、`slot_1.json`，内容是合法 JSON |
