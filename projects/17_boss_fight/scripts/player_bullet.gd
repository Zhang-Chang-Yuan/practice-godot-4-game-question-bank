extends Area2D
## 玩家子弹（已实现：朝方向飞，撞到 boss 就交给 boss 处理）

var direction: Vector2 = Vector2.UP
var speed: float = 780.0
var damage: int = 4


func _ready() -> void:
	add_to_group("player_bullet")
	get_tree().create_timer(2.0).timeout.connect(queue_free)


func _process(delta: float) -> void:
	position += direction * speed * delta
