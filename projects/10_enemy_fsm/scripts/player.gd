extends CharacterBody2D
## 玩家（已实现：移动 + 受伤）

var hp: int = 5


func _ready() -> void:
	add_to_group("player")


func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * 300.0
	move_and_slide()
	position = position.clamp(Vector2(24, 24), Vector2(936, 576))


func take_hit(amount: int) -> void:
	hp = maxi(0, hp - amount)
	var hud := get_tree().get_first_node_in_group("hud")
	if hud:
		hud.update_hp(hp)
