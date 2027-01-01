extends Node2D
## 塔的子弹（已实现：直线飞向目标点，到了就消失）

var target: Node2D
var damage: int = 6
var speed: float = 620.0
var _dir: Vector2 = Vector2.RIGHT


func setup(from: Vector2, to_enemy: Node2D, dmg: int) -> void:
	global_position = from
	target = to_enemy
	damage = dmg
	if is_instance_valid(target):
		_dir = (target.global_position - from).normalized()
	rotation = _dir.angle()


func _process(delta: float) -> void:
	global_position += _dir * speed * delta
	if not is_instance_valid(target):
		queue_free()
		return
	if global_position.distance_to(target.global_position) < 14.0:
		target.take_damage(damage)
		queue_free()
