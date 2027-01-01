extends CharacterBody2D
## 玩家（已实现，本题不用改）

@export var speed: float = 300.0


func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * speed
	move_and_slide()
