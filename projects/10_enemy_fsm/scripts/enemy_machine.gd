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
	# TODO V10-1：收集状态子节点并启动
	#   for c in get_children():
	#       if c is EnemyState:
	#           states[c.name] = c
	#           c.enemy = enemy
	#           c.machine = self
	#   current = states.get(initial_state)
	#   if current == null: push_error("没有初始状态"); return
	#   current.enter()
	push_warning("TODO V10-1：状态机还没启动")


func _physics_process(delta: float) -> void:
	if current != null:
		current.update(delta)


func change_state(next_name: String) -> void:
	# TODO V10-2：切换状态（同第 12 题思路，但这里状态类叫 EnemyState）
	#   var next: EnemyState = states.get(next_name)
	#   if next == null or next == current: return
	#   current.exit()
	#   var prev := current
	#   current = next
	#   current.enter(prev)
	push_warning("TODO V10-2：change_state 还没写")
