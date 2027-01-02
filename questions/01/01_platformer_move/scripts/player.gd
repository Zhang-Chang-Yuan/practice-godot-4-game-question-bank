extends CharacterBody2D
## 第 01 题：2D 平台跳跃的移动手感
##
## 玩家是一个 CharacterBody2D。平台游戏的手感 90% 取决于这一段的写法：
## 重力、水平加速、跳跃、落地判定。
##
## 参考：godot-demo-projects/2d/kinematic_character、HarmonyHoney/CandyWrapper

const SPEED := 320.0
const JUMP_VELOCITY := -700.0
## 重力加速度（像素/秒²）。Godot 里默认重力约 980，平台游戏常用 1400~1800 更"脆"
const GRAVITY := 1600.0
## 掉到这个高度以下就重生（防止掉出地图后卡住）
const FALL_LIMIT := 900.0

var spawn_point: Vector2


func _ready() -> void:
	spawn_point = global_position


func _physics_process(delta: float) -> void:
	# 重力：持续向下加速，落地后由 move_and_slide 抵消
	velocity.y += GRAVITY * delta

	# 水平移动：Input.get_axis 返回 -1.0 ~ 1.0
	var dir := Input.get_axis("ui_left", "ui_right")
	velocity.x = dir * SPEED

	# 跳跃：必须用 just_pressed（按住不会连跳），且只能在地面跳
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# 真正移动和落地处理
	move_and_slide()
	_keep_in_world()


func _keep_in_world() -> void:
	if global_position.y > FALL_LIMIT:
		global_position = spawn_point
		velocity = Vector2.ZERO
