extends CharacterBody2D
## 玩家（已实现）


func _ready() -> void:
	add_to_group("player")


func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * 320.0
	move_and_slide()
