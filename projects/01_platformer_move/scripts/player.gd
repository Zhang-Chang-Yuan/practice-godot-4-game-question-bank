extends CharacterBody2D
## 第 01 题：2D 平台跳跃的移动手感
##
## 玩家是一个 CharacterBody2D。平台游戏的手感 90% 取决于这一段的写法：
## 重力、水平加速、跳跃、落地判定。
##
## 参考：godot-demo-projects/2d/kinematic_character、HarmonyHoney/CandyWrapper

const SPEED := 320.0
const JUMP_VELOCITY := -560.0
## 重力加速度（像素/秒²）。Godot 里默认重力约 980，平台游戏常用 1400~1800 更"脆"
const GRAVITY := 1600.0
## 掉到这个高度以下就重生（防止掉出地图后卡住）
const FALL_LIMIT := 900.0

var spawn_point: Vector2


func _ready() -> void:
	spawn_point = global_position


func _physics_process(delta: float) -> void:
	# TODO V01-1：加重力
	#   velocity.y += GRAVITY * delta
	# 提示：不加这句，角色会悬在空中或者匀速下落，跳起来像在月球
	pass

	# TODO V01-2：水平移动
	#   var dir := Input.get_axis("ui_left", "ui_right")     # 返回 -1.0 ~ 1.0
	#   velocity.x = dir * SPEED
	# 进阶：想要"加速/减速"手感就用 move_toward(velocity.x, dir * SPEED, accel * delta)
	pass

	# TODO V01-3：跳跃
	#   if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#       velocity.y = JUMP_VELOCITY
	# 注意：必须用 is_action_just_pressed，用 is_action_pressed 会按住连跳；
	#      is_on_floor() 是 CharacterBody2D 的落地判定，写完 move_and_slide 才会有值
	pass

	# 下面两行不用改：真正让角色移动 + 落地后 y 速度归零，都是 move_and_slide 内部做的
	move_and_slide()
	_keep_in_world()


func _keep_in_world() -> void:
	if global_position.y > FALL_LIMIT:
		global_position = spawn_point
		velocity = Vector2.ZERO
