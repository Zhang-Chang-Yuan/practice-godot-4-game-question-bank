extends PanelContainer
## 第 06 题：背包格子（拖放的核心在这里）
##
## Godot 的拖放不需要自己算鼠标位置，只要实现这三个回调：
##   _get_drag_data(at_position)   → 返回「我要拖什么东西」（返回 null 表示不拖）
##   _can_drop_data(at_position, data) → 返回 true/false，决定能不能放
##   _drop_data(at_position, data) → 真的放下时执行交换
## 参考：godot-demo-projects/gui/drag_and_drop、don-tnowe/godot-wyvernbox-inventory

## 格子里放的东西：{id, name, color}，null 表示空格
var item: Dictionary = {}

@onready var icon: ColorRect = $Icon
@onready var name_label: Label = %Name


func set_item(new_item: Dictionary) -> void:
	item = new_item
	_refresh()


func _refresh() -> void:
	# 已实现：把数据画到格子上
	if item.is_empty():
		icon.color = Color(0.2, 0.24, 0.3, 1)
		name_label.text = ""
	else:
		icon.color = item.get("color", Color(0.4, 0.6, 0.9))
		name_label.text = item.get("name", "?")


func _get_drag_data(_at_position: Vector2) -> Variant:
	# TODO V06-1：返回要拖的数据，并给一个跟随鼠标的预览
	#   if item.is_empty(): return null
	#   var preview := Label.new()
	#   preview.text = item["name"]
	#   preview.add_theme_color_override("font_color", Color(1, 1, 0.6))
	#   set_drag_preview(preview)             # 这个预览会自动跟着鼠标
	#   return {"from": self, "item": item}
	push_warning("TODO V06-1：拖拽数据还没写")
	return null


func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	# TODO V06-2：判断能不能放
	#   return data is Dictionary and data.has("item") and data.get("from") != self
	# 提示：返回 true 时，鼠标经过的格子会显示系统高亮
	return false


func _drop_data(_at_position: Vector2, data: Variant) -> void:
	# TODO V06-3：交换两个格子的物品
	#   var from_slot = data["from"]
	#   var tmp := item                    # 本格当前的（可能为空）
	#   set_item(from_slot.item)           # 本格拿到对方的
	#   from_slot.set_item(tmp)            # 对方拿到本格原来的
	# 进阶：拖到空格是「移动」，拖到有物品的格子是「交换」——上面这段天然都支持
	push_warning("TODO V06-3：放下还没写")


func _get_tooltip(_at_position: Vector2) -> String:
	return "空格" if item.is_empty() else str(item.get("name", ""))
