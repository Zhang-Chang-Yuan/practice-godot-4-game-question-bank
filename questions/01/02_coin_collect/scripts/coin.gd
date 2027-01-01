extends Area2D
## 金币（不需要改）：自己转圈、被吃掉时播个放大动画

var collected: bool = false


func _ready() -> void:
	var tw := create_tween().set_loops()
	tw.tween_property(self, "scale", Vector2(1.15, 0.85), 0.5)
	tw.tween_property(self, "scale", Vector2(0.85, 1.15), 0.5)
