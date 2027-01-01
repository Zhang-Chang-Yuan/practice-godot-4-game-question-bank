extends CharacterBody2D
## 第 03 题：射击（冷却、生成子弹、方向）
##
## 知识点：preload + instantiate、Timer 做冷却、Marker2D 枪口、
##         节点层级（子弹挂到父节点而不是玩家身上）、Area2D 命中回调
## 参考：SakuyaCN/TowDownGame（俯视射击）、godot-demo-projects/2d/dodge_the_creeps

const BULLET_SCENE := preload("res://scenes/bullet.tscn")

@onready var muzzle: Marker2D = %Muzzle
@onready var cooldown: Timer = %Cooldown

var aim: Vector2 = Vector2.RIGHT


func _ready() -> void:
	add_to_group("player")
	# TODO V03-1：开火链路的准备
	#   1) 让冷却 Timer 一开始就"可用"：cooldown.start()
	#      （也可以不 start，改成 ready 时不挡第一发——两种都行，自己想清楚）
	#   2) 连上 cooldown.timeout 到 _on_cooldown_timeout
	pass


func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * 320.0
	move_and_slide()

	# 瞄准方向：默认朝右，用键盘上下左右顺手改朝向（没有鼠标也能玩）
	if dir != Vector2.ZERO:
		aim = dir.normalized()
		rotation = aim.angle()

	# TODO V03-2：按空格开火（受冷却限制）
	#   if Input.is_action_pressed("ui_accept") and cooldown.is_stopped():
	#       _shoot()
	pass


func _shoot() -> void:
	# TODO V03-3：生成一颗子弹
	#   var bullet := BULLET_SCENE.instantiate() as Area2D
	#   bullet.direction = aim
	#   bullet.global_position = muzzle.global_position
	#   bullet.rotation = aim.angle()
	#   get_parent().add_child(bullet)        # 关键：挂到父节点，子弹才不会跟着玩家转
	#   bullet.body_entered.connect(_on_bullet_hit)   # Area2D 打物理体；打靶子用 area_entered
	#   cooldown.start()
	push_warning("TODO V03-3：射击还没写")


func _on_bullet_hit(_body: Node2D) -> void:
	pass


func _on_cooldown_timeout() -> void:
	pass
