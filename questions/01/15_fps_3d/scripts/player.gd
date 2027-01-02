extends CharacterBody3D
## 第 15 题：3D 第一人称控制 + 射线射击
##
## 知识点：鼠标视角（rotate_y / rotate_x + clamp）、WASD 移动（transform.basis）、
##         鼠标捕获 Input.mouse_mode、Camera3D.project_ray_*、intersect_ray
## 参考：Whimfoome/godot-FirstPersonStarter（Godot 4 FPS 模板）、
##      godot-demo-projects/3d/kinematic_character

@export var speed: float = 6.0
@export var mouse_sensitivity: float = 0.0025

@onready var camera: Camera3D = $Camera3D


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# 左右：转整个身体；上下：只转相机，并限制俯仰角
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		camera.rotation.x = clampf(camera.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))

	if event.is_action_pressed("ui_accept"):
		_shoot()

	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
		_shoot()


func _physics_process(delta: float) -> void:
	# 把 2D 输入按角色当前朝向转换成 3D 水平移动方向
	var input := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var dir := (transform.basis * Vector3(input.x, 0.0, input.y)).normalized()
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed

	# 简单重力：落地时清零，避免穿过地面
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	else:
		velocity.y = 0.0
	move_and_slide()


func _shoot() -> void:
	var center := get_viewport().get_visible_rect().size * 0.5
	var from := camera.project_ray_origin(center)
	var to := from + camera.project_ray_normal(center) * 100.0
	var query := PhysicsRayQueryParameters3D.create(from, to)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	var body = hit.get("collider")
	if body != null and body.is_in_group("target"):
		body.hit()
