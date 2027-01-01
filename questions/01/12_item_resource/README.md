# 第 12 题：物品资源与权重掉落（12_item_resource）

> 期：`01` ｜ 出题范围：`questions/L3-system-architecture.md` ｜ [返回题目索引](../../index.md)

**场景**：击杀怪物掉落装备。四件装备（普通/稀有/史诗/传说）各自有权重，越稀有越难掉；日志里按稀有度上色。

**工程**：`questions/01/12_item_resource/`　**难度**：★★★☆☆

## 做成什么样

1. 点「击杀」按钮，日志多一行，形如「【稀有】精铁长刀　攻击力 +24」，颜色随稀有度变化。
2. 连点 40 次：普通最多、传说最少（明显符合权重 30 : 14 : 5 : 1）。
3. 往 `resources/data/` 里加一个 `.tres`，重启后也能掉出来（不写死 4 件）。
4. 起始未加载时点按钮不报错。

## 知识点

`class_name` + `extends Resource`、`@export` 与枚举在 `.tres` 里的表现、`DirAccess` 扫描、`ResourceLoader.load`、权重随机算法、`RichTextLabel.append_text` + BBCode 颜色。

> `resources/item_data.gd` 已写好；`resources/data/*.tres` 是纯文本，打开看看 `rarity = 3` 是怎么对应枚举的。

## TODO 清单

| 编号 | 位置 | 要求 |
| --- | --- | --- |
| V12-1 | `scripts/main.gd` `_ready` | `DirAccess` 遍历目录 → 筛 `.tres` → `ResourceLoader.load(...) as ItemData` 收进 `items` → 清 `hint` |
| V12-2 | `_on_kill_pressed` | 权重随机抽一件 → `_log_drop(picked)` |

## 容易踩的坑

- 权重随机写成 `randi() % items.size()`：变成等概率，传说满地掉。
- 累加权重用 `int`：`drop_weight` 是 `float`，会被截断成 0。
- `get_next()` 循环忘了 `list_dir_end()`。
- `as ItemData` 依赖 `class_name ItemData`，删掉就全是 `null`。
- BBCode 颜色写成 `#RRGGBBAA` 却传了 `Color.to_html(true)`（带 alpha），视觉上偏淡。

**参考**：`bitbrain/pandora`（Godot 4 RPG 数据管理）、`don-tnowe/godot-wyvernbox-inventory`（带稀有度的物品系统）

---

## 自查锚点

> 通用要求：运行时输出面板没有红色 `SCRIPT ERROR`，也没有残留的 `WARNING: TODO Vxx`。

| # | 锚点 |
| --- | --- |
| 1 | 点「击杀」：日志多一行，格式含稀有度与「攻击力 +N」 |
| 2 | 颜色区分：普通灰白 / 稀有蓝 / 史诗紫 / 传说橙 |
| 3 | 连点 40 次：普通明显最多，传说是 0~2 次（权重 30:14:5:1，理论 60%/28%/10%/2%） |
| 4 | 复制一个 `.tres` 改 id 与名字：重启后也会掉出来 |
| 5 | 未加载完成时点按钮：不报错 |
