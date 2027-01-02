extends Area2D
## 子弹

@export var speed: float = 900.0
@export var life: float = 1.2

var direction: Vector2 = Vector2.RIGHT


func _ready() -> void:
	# 到时间自己销毁（防止飞出屏幕的子弹永远留在场景树里）
	get_tree().create_timer(life).timeout.connect(queue_free)


func _process(delta: float) -> void:
	# Area2D 不受物理引擎推动，沿着发射方向手动移动。
	position += direction * speed * delta
