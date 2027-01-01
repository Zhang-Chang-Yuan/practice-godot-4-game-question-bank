extends CharacterBody2D
## 玩家（已实现：移动 + 自动朝 Boss 射击 + 受伤）

const BULLET_SCENE := preload("res://scenes/player_bullet.tscn")

@export var speed: float = 300.0
@export var fire_interval: float = 0.14

var hp: int = 6
var _cd: float = 0.0
var boss: Node2D


func _ready() -> void:
	add_to_group("player")
	boss = get_tree().get_first_node_in_group("boss")


func _physics_process(delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * speed
	move_and_slide()
	position = position.clamp(Vector2(30, 30), Vector2(930, 570))

	_cd -= delta
	if _cd <= 0.0 and Input.is_action_pressed("ui_accept") and is_instance_valid(boss):
		_cd = fire_interval
		_fire()


func _fire() -> void:
	var b := BULLET_SCENE.instantiate()
	b.global_position = global_position
	b.direction = (boss.global_position - global_position).normalized()
	get_parent().add_child(b)


func take_hit(amount: int) -> void:
	hp = maxi(0, hp - amount)
	var main := get_tree().get_first_node_in_group("battle")
	if main:
		main.update_hud()
	if hp <= 0:
		var main2 := get_tree().get_first_node_in_group("battle")
		if main2:
			main2.game_over(false)
