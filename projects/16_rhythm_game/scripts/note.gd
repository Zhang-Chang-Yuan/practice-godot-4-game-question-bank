extends ColorRect
## 单个音符（已实现：往下掉 + 到底部自动消失）

const FALL_SPEED := 480.0

var lane: int = 0
var judged: bool = false


func _process(delta: float) -> void:
	position.y += FALL_SPEED * delta
	if position.y > 700.0:
		queue_free()
