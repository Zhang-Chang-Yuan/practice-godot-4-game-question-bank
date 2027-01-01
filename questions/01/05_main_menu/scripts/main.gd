extends Control
## 第 05 题：主菜单 + 场景切换 + 淡入淡出
##
## 知识点：Button.pressed、change_scene_to_file、Tween 做转场、
##         AudioServer 之外的「按钮可点/不可点」状态、退出游戏
## 参考：HarmonyHoney/CandyWrapper（街机平台游戏的主循环与场景切换）

const GAME_SCENE := "res://scenes/game.tscn"
const SAVE_FILE := "user://savegame.json"

@onready var start_button: Button = %StartButton
@onready var continue_button: Button = %ContinueButton
@onready var quit_button: Button = %QuitButton
@onready var hint: Label = %Hint
@onready var fade: ColorRect = %Fade

var _switching: bool = false


func _ready() -> void:
	# TODO V05-1：三个按钮连信号
	#   start_button.pressed.connect(_on_start_pressed)
	#   continue_button.pressed.connect(_on_continue_pressed)
	#   quit_button.pressed.connect(_on_quit_pressed)
	# 进来先把淡入层调透明，避免遮住界面（它现已是 alpha=0，可不动）

	# TODO V05-2：「继续游戏」有没有存档决定能不能点
	#   continue_button.disabled = not FileAccess.file_exists(SAVE_FILE)
	#   并且在 hint 里说明原因（没有存档 → 灰着）
	hint.text = "TODO V05：按钮都还没连"


func _on_start_pressed() -> void:
	# TODO V05-3：开始游戏 = 淡出 + 切场景
	#   if _switching: return
	#   _switching = true
	#   var tw := create_tween()
	#   tw.tween_property(fade, "color:a", 1.0, 0.35)
	#   await tw.finished
	#   get_tree().change_scene_to_file(GAME_SCENE)
	push_warning("TODO V05-3：开始游戏还没写")


func _on_continue_pressed() -> void:
	# 继续游戏这里只需要和开始一样进关卡（真正的读档在第 11 题）
	_go_to_game()


func _on_quit_pressed() -> void:
	# TODO V05-4：退出游戏
	#   get_tree().quit()
	push_warning("TODO V05-4：退出还没写")


func _go_to_game() -> void:
	# 已实现：淡出后切场景（给你对照 V05-3 的异步写法）
	if _switching:
		return
	_switching = true
	var tw := create_tween()
	tw.tween_property(fade, "color:a", 1.0, 0.35)
	await tw.finished
	get_tree().change_scene_to_file(GAME_SCENE)
