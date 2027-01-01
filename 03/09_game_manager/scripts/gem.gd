extends Area2D
## 宝石：被吃掉就给 GameManager 加分（不用改）

@export var value: int = 10


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	Game.add_score(value)
	queue_free()
