extends Node2D
## 第 04 题：受击反馈三件套（HUD 血量 / 屏幕着色器 / 镜头抖动）
##
## 知识点：用代码往容器里塞节点、ShaderMaterial 参数动画、Camera2D.offset 衰减
## 参考：godot-demo-projects/2d/dodge_the_creeps（受击与生命值）、
##      gdquest-demos/godot-4-new-features（着色器与相机效果）

@onready var hearts: HBoxContainer = %Hearts
@onready var camera: Camera2D = %Camera2D
@onready var overlay: ColorRect = %DamageOverlay
@onready var hint: Label = %Hint

const MAX_HP := 3

var hp: int = MAX_HP
var shake: float = 0.0


func _ready() -> void:
	_build_hearts()


func _unhandled_input(event: InputEvent) -> void:
	# TODO V04-1：空格受击
	#   if event.is_action_pressed("ui_accept"):
	#       _take_damage()
	# 说明：_unhandled_input 拿到的 event 是输入事件本身，不是「按下动作」，
	#      必须用 event.is_action_pressed(...) 判断
	pass


func _build_hearts() -> void:
	# 这段已实现：用代码往 HBox 里塞血条方块，然后 _refresh_hearts 按血量上色
	for i in MAX_HP:
		var heart := ColorRect.new()
		heart.custom_minimum_size = Vector2(44, 34)
		heart.name = "Heart%d" % i
		hearts.add_child(heart)
	_refresh_hearts()


func _refresh_hearts() -> void:
	for i in hearts.get_child_count():
		var heart := hearts.get_child(i) as ColorRect
		heart.color = Color(0.95, 0.3, 0.35) if i < hp else Color(0.22, 0.24, 0.3)


func _take_damage() -> void:
	# TODO V04-2：扣血 + 刷新 + 受伤反馈
	#   if hp <= 0: return
	#   hp -= 1
	#   _refresh_hearts()
	#   _flash()          # 屏幕红一下（见下）
	#   shake = 14.0      # 交给 _process 做抖动
	#   if hp == 0: hint.text = "HP 归零：按空格可以继续测试（题目不判死亡）"
	push_warning("TODO V04-2：扣血还没写")


func _flash() -> void:
	# TODO V04-4：让着色器的 intensity 从 1 平滑回落到 0
	#   var mat := overlay.material as ShaderMaterial
	#   mat.set_shader_parameter("intensity", 1.0)
	#   var tw := create_tween()
	#   tw.tween_method(func(v: float): mat.set_shader_parameter("intensity", v), 1.0, 0.0, 0.45)
	# 注意：tween_method 的第一个参数是 Callable，lambda 里别用 mat 之外的临时对象
	push_warning("TODO V04-4：屏幕闪红还没写")


func _process(delta: float) -> void:
	# 这段已实现：镜头抖动衰减（shake 由 _take_damage 设值，你只需要让它有值）
	if shake > 0.01:
		camera.offset = Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
		shake = lerpf(shake, 0.0, clampf(delta * 12.0, 0.0, 1.0))
	else:
		camera.offset = Vector2.ZERO
