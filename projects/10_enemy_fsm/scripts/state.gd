class_name EnemyState
extends Node
## 敌人状态基类（已实现，作为范例）

var enemy: CharacterBody2D
var machine: EnemyMachine


func enter(_prev: EnemyState = null) -> void:
	pass


func exit() -> void:
	pass


func update(_delta: float) -> void:
	pass
