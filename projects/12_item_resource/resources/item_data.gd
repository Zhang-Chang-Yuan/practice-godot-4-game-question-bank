class_name ItemData
extends Resource
## 物品数据（这段已写好，读一遍理解 @export + 枚举怎么变成 .tres 里的下拉框）

enum Rarity { COMMON, RARE, EPIC, LEGENDARY }

@export var id: String = ""
@export var display_name: String = ""
@export var rarity: Rarity = Rarity.COMMON
@export var power: int = 0
## 掉落权重：越大越容易掉
@export var drop_weight: float = 10.0
