extends Area2D
## 靶子（不用改）：被打中会闪白，累计命中次数给自己加个数字标签

var hits: int = 0


func hit() -> void:
	hits += 1
	var tw := create_tween()
	tw.tween_property(self, "modulate", Color(3, 3, 3), 0.05)
	tw.tween_property(self, "modulate", Color.WHITE, 0.15)
