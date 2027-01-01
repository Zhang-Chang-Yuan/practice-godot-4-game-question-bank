extends Area2D
## Boss 弹幕（已实现：直线飞，碰到玩家就造成伤害）

var direction: Vector2 = Vector2.DOWN
var speed: float = 220.0
var damage: int = 1


func _ready() -> void:
	get_tree().create_timer(6.0).timeout.connect(queue_free)
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	position += direction * speed * delta


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.take_hit(damage)
		queue_free()
