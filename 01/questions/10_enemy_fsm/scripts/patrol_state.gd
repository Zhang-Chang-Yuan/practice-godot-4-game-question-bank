extends EnemyState
## 巡逻状态（已实现，看清楚它怎么"看见"玩家）

@export var left_x: float = 180.0
@export var right_x: float = 520.0
@export var speed: float = 90.0

var dir: float = 1.0


func enter(_prev: EnemyState = null) -> void:
	print("[Enemy] 巡逻")


func update(_delta: float) -> void:
	# 看见玩家就追
	var player := enemy.get_tree().get_first_node_in_group("player") as Node2D
	if player != null and enemy.can_see(player):
		machine.change_state("Chase")
		return

	enemy.velocity.x = dir * speed
	enemy.move_and_slide()
	if enemy.global_position.x > right_x:
		dir = -1.0
	elif enemy.global_position.x < left_x:
		dir = 1.0
