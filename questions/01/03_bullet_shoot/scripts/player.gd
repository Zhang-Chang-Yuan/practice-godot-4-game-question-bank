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
	# 每次开火后只冷却一次，到点自动停止；初始为停止状态，所以第一发可以立刻打出。
	cooldown.one_shot = true
	cooldown.timeout.connect(_on_cooldown_timeout)


func _physics_process(_delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * 320.0
	move_and_slide()

	# 瞄准方向：默认朝右，用键盘上下左右顺手改朝向（没有鼠标也能玩）
	if dir != Vector2.ZERO:
		aim = dir.normalized()
		rotation = aim.angle()

	# 按住空格时，只要冷却结束就继续开火。
	if Input.is_action_pressed("ui_accept") and cooldown.is_stopped():
		_shoot()


func _shoot() -> void:
	var bullet := BULLET_SCENE.instantiate() as Area2D
	bullet.direction = aim
	bullet.rotation = aim.angle()

	# 挂到玩家父节点（Main），避免子弹继承玩家的移动和旋转。
	get_parent().add_child(bullet)
	bullet.global_position = muzzle.global_position

	bullet.area_entered.connect(_on_bullet_hit)
	cooldown.start()


func _on_bullet_hit(area: Area2D) -> void:
	if area.has_method("hit"):
		# 命中后的处理交给 Main，玩家只负责开火。
		get_parent().register_hit(area)


func _on_cooldown_timeout() -> void:
	pass
