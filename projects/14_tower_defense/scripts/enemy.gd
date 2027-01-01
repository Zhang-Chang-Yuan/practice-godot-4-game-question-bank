extends Node2D
## 沿路点行走的敌人（移动已实现）

@export var max_hp: int = 24
@export var speed: float = 62.0
@export var reward: int = 12

var hp: int = 24
var waypoints: PackedVector2Array = PackedVector2Array()
var wp_index: int = 1


func _ready() -> void:
	add_to_group("enemy")
	hp = max_hp
	waypoints = get_tree().get_first_node_in_group("level").waypoints


func _process(delta: float) -> void:
	if waypoints.size() < 2 or wp_index >= waypoints.size():
		return
	var target: Vector2 = waypoints[wp_index]
	global_position = global_position.move_toward(target, speed * delta)
	if global_position.distance_to(target) < 3.0:
		wp_index += 1
		if wp_index >= waypoints.size():
			var level := get_tree().get_first_node_in_group("level")
			level.lose_life()
			queue_free()


func take_damage(amount: int) -> void:
	hp -= amount
	modulate = Color(2, 2, 2)
	var tw := create_tween()
	tw.tween_property(self, "modulate", Color.WHITE, 0.12)
	if hp <= 0:
		var level := get_tree().get_first_node_in_group("level")
		level.pay_gold(reward)
		queue_free()
