extends Control
## 场景入口：生成 4×4 格子并塞几个物品（这部分已实现，不用改）

const SLOT_SCENE := preload("res://scenes/slot.tscn")

@onready var grid: GridContainer = %Grid
@onready var hint: Label = %Hint

## 初始物品：slot_index → 物品数据
var initial_items: Dictionary = {
	0: {"id": "sword", "name": "铁剑", "color": Color(0.7, 0.75, 0.85)},
	1: {"id": "potion", "name": "红药水", "color": Color(0.85, 0.3, 0.35)},
	5: {"id": "shield", "name": "木盾", "color": Color(0.55, 0.4, 0.25)},
	6: {"id": "scroll", "name": "火球卷轴", "color": Color(0.9, 0.6, 0.3)},
	10: {"id": "ring", "name": "力量指环", "color": Color(0.55, 0.35, 0.9)},
}


func _ready() -> void:
	for i in 16:
		var slot := SLOT_SCENE.instantiate()
		grid.add_child(slot)
		slot.name = "Slot%d" % i
		if initial_items.has(i):
			slot.set_item(initial_items[i])
