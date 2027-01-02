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
	start_button.pressed.connect(_on_start_pressed)
	continue_button.pressed.connect(_on_continue_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	var has_save := FileAccess.file_exists(SAVE_FILE)
	continue_button.disabled = not has_save
	hint.text = "检测到存档，可以继续游戏" if has_save else "没有找到存档，无法继续游戏"


func _on_start_pressed() -> void:
	if _switching:
		return
	_switching = true
	var tw := create_tween()
	tw.tween_property(fade, "color:a", 1.0, 0.35)
	await tw.finished
	get_tree().change_scene_to_file(GAME_SCENE)


func _on_continue_pressed() -> void:
	# 继续游戏这里只需要和开始一样进关卡（真正的读档在第 11 题）
	_go_to_game()


func _on_quit_pressed() -> void:
	get_tree().quit()


func _go_to_game() -> void:
	# 已实现：淡出后切场景（给你对照 V05-3 的异步写法）
	if _switching:
		return
	_switching = true
	var tw := create_tween()
	tw.tween_property(fade, "color:a", 1.0, 0.35)
	await tw.finished
	get_tree().change_scene_to_file(GAME_SCENE)
