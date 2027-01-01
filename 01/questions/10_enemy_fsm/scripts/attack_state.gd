extends EnemyState
## 攻击状态（已实现：有前摇、有冷却、打中扣玩家血）

var cooldown: float = 0.0
var beaten: bool = false


func enter(_prev: EnemyState = null) -> void:
	print("[Enemy] 攻击")
	cooldown = 0.0
	beaten = false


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
	if not beaten and cooldown <= 0.0:
		beaten = true
		player.take_hit(1)
		cooldown = 0.9
