class_name EnemyMachine
extends Node
## 第 10 题：敌人 AI 状态机（巡逻 → 追击 → 攻击）
##
## 知识点：节点式状态机、视野 Area2D、状态间数据共享、多态
## 参考：godot-demo-projects/2d/finite_state_machine、EeroLai/abyssal-walker（动作 RPG 敌人）

@export var enemy: CharacterBody2D
@export var initial_state: String = "Patrol"

var current: EnemyState
var states: Dictionary = {}


func _ready() -> void:
	for c in get_children():
		if c is EnemyState:
			states[String(c.name)] = c
			c.enemy = enemy
			c.machine = self
	current = states.get(initial_state)
	if current == null:
		push_error("没有初始状态：" + initial_state)
		return
	current.enter()


func _physics_process(delta: float) -> void:
	if current != null:
		current.update(delta)


func change_state(next_name: String) -> void:
	var next: EnemyState = states.get(next_name)
	if next == null or next == current:
		return
	var prev := current
	if prev != null:
		prev.exit()
	current = next
	current.enter(prev)
