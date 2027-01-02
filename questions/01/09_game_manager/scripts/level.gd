extends Node2D
## 关卡脚本：两个关卡共用一个脚本
##
## 职责：把「走到右上角终点」这件事报给 GameManager，由它决定去哪一关。
## 这就是「场景不该自己知道下一关是谁」的做法。

@onready var goal: Area2D = %Goal

var _leaving: bool = false


func _ready() -> void:
	# 终点区域需要一个碰撞形状（场景里 Shape 节点是空的，用代码补一个矩形）
	var shape := RectangleShape2D.new()
	shape.size = Vector2(80, 120)
	var col := goal.get_node("Shape") as CollisionShape2D
	col.shape = shape
	goal.body_entered.connect(_on_goal_entered)


func _on_goal_entered(body: Node2D) -> void:
	if not body.is_in_group("player") or _leaving:
		return
	_leaving = true
	var next := Game.level_index + 1
	if next >= Game.LEVELS.size():
		Game.reset_run()
		Game.goto_level(0)
	else:
		Game.goto_level(next)
