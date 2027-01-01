extends Node2D
## 第 14 题：塔的索敌与开火
##
## 知识点：范围内找最近敌人、冷却计时、生成子弹、攻击力
## 参考：quiver-dev/tower-defense-godot4（Godot 4.7 塔防模板）、
##      ape1121/Godot-4-Tower-Defense-Template

const BULLET_SCENE := preload("res://scenes/bullet.tscn")

@export var attack_range: float = 150.0
@export var cooldown: float = 0.8
@export var damage: int = 6

var _cd: float = 0.0


func _process(delta: float) -> void:
	_cd -= delta
	# TODO V14-2：找目标 + 开火
	#   if _cd > 0.0: return
	#   var target := _find_target()
	#   if target == null: return
	#   var bullet := BULLET_SCENE.instantiate()
	#   get_parent().add_child(bullet)
	#   bullet.setup(global_position, target, damage)
	#   _cd = cooldown
	#   queue_redraw()  # 想画个开火闪光的话
	pass


func _find_target() -> Node2D:
	# TODO V14-1：在 attack_range 内找最近的敌人
	#   var best: Node2D = null
	#   var best_d := attack_range
	#   for e in get_tree().get_nodes_in_group("enemy"):
	#       var d := global_position.distance_to(e.global_position)
	#       if d < best_d: best_d = d; best = e
	#   return best
	return null


func _draw() -> void:
	# 已实现：画射程圈与塔身
	draw_circle(Vector2.ZERO, attack_range, Color(0.4, 0.7, 1.0, 0.10))
	draw_rect(Rect2(-16, -16, 32, 32), Color(0.35, 0.6, 0.95))
	draw_rect(Rect2(-22, -22, 44, 44), Color(0.28, 0.45, 0.7), false, 2.0)
