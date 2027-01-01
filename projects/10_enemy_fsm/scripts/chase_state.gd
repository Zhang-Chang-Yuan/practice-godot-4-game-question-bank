extends EnemyState
## 追击状态（你要补移动逻辑）

@export var speed: float = 170.0


func enter(_prev: EnemyState = null) -> void:
	print("[Enemy] 追击")


func update(_delta: float) -> void:
	var player := enemy.get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		machine.change_state("Patrol")
		return

	# 跑出视野就放弃
	if not enemy.can_see(player):
		machine.change_state("Patrol")
		return

	# 近了就攻击
	if enemy.global_position.distance_to(player.global_position) < enemy.attack_range:
		machine.change_state("Attack")
		return

	# TODO V10-3：朝玩家移动
	#   var dir := (player.global_position - enemy.global_position).normalized()
	#   enemy.velocity = dir * speed
	#   enemy.move_and_slide()
	pass
