extends EnemyState
## 攻击状态：贴近后固定站位，每 0.9 秒造成 1 点伤害

var cooldown: float = 0.0


func enter(_prev: EnemyState = null) -> void:
	print("[Enemy] 攻击")
	cooldown = 0.0


func update(delta: float) -> void:
	var player := enemy.get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		machine.change_state("Patrol")
		return

	var dist: float = enemy.global_position.distance_to(player.global_position)
	if dist > enemy.attack_range * 1.35:
		machine.change_state("Chase")
		return

	enemy.velocity = Vector2.ZERO
	enemy.move_and_slide()

	cooldown -= delta
	if cooldown <= 0.0:
		player.take_hit(1)
		cooldown = 0.9
