# 第 06 题：背包拖放（06_inventory_grid）

> 期：`01` ｜ 出题范围：`questions/L2-game-ui.md` ｜ [返回题目索引](../../index.md)

**场景**：4×4 行囊格，里面散落 5 件装备。把物品拖到空格 = 移动；拖到已有物品的格 = 交换；拖到自己身上 = 无效。

**工程**：`questions/01/06_inventory_grid/`　**难度**：★★★☆☆

## 做成什么样

1. 按住物品拖动：鼠标下跟着一个文字预览（显示物品名）。
2. 拖到别的格子时，目标格有系统高亮（`_can_drop_data` 返回 true 才有）。
3. 放到空格：物品移过去，原格变空。
4. 放到有物品的格：两格交换。
5. 拖回自己：不报错、不变化。
6. 鼠标悬停 0.5 秒以上，显示物品名提示。

## 知识点

Control 的三个拖放虚函数、`set_drag_preview()`、`Variant` 传参、`_get_tooltip`、`PanelContainer` + 子节点叠放。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V06-1 | `scripts/slot.gd` `_get_drag_data` | 空格返回 `null`；否则造一个 `Label` 预览、`set_drag_preview()`、返回带 `from` 和 `item` 的字典 |
| V06-2 | `_can_drop_data` | `data` 是字典且含 `item`、且 `from != self` 才返回 true |
| V06-3 | `_drop_data` | 交换两格的 `item` 并各自 `set_item()` |

## 容易踩的坑

- `_get_drag_data` 返回 `self` 而不是字典：`_drop_data` 里拿不到物品数据。
- `_can_drop_data` 恒返回 true：拖回自己也能放，物品变两份（同一字典引用被两边持有）。
- 直接 `item = data["item"]` 而不判空：空字典拖过去，目标格图标变空白但没清 `name_label`（`set_item` 里已处理，别绕过它）。
- 拖放要求节点 `mouse_filter` 为 `STOP`（默认就是）；把 PanelContainer 的 filter 改成 IGNORE 就拖不动了。

**参考**：`godot-demo-projects/gui/drag_and_drop`（官方拖放 demo）、`don-tnowe/godot-wyvernbox-inventory`

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 16 个格子，其中 5 个有物品（铁剑/红药水/木盾/火球卷轴/力量指环），文字居中 |
| 2 | 拖动物品时鼠标下跟着一个黄色文字预览 |
| 3 | 拖到空格上方时该格高亮；放到空格：物品移过去，原格变空 |
| 4 | 拖到有物品的格：两格内容互换，数量不增不减（还是 5 件） |
| 5 | 拖回自己身上：无变化、不报错 |
| 6 | 鼠标悬停一会儿弹出物品名提示 |
