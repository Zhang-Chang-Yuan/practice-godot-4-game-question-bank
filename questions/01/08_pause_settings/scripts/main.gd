extends Node2D
## 第 08 题：暂停菜单 + 音量 / 全屏设置持久化
##
## 知识点：get_tree().paused、process_mode（PROCESS_MODE_ALWAYS）、
##         AudioServer.set_bus_volume_db + linear_to_db、DisplayServer.window_set_mode、
##         设置项存 JSON
## 参考：Whimfoome/godot-FirstPersonStarter（FPS 模板里的设置面板）、
##      godot-demo-projects/gui/control_gallery

const SETTINGS_PATH := "user://settings.json"

@onready var pause_menu: Control = %PauseMenu
@onready var volume: HSlider = %Volume
@onready var vol_label: Label = %VolLabel
@onready var fullscreen: CheckButton = %Fullscreen
@onready var resume_button: Button = %Resume
@onready var quit_button: Button = %Quit


func _ready() -> void:
	# Main 自身需要暂停后仍能接收 Esc；玩家显式设成可暂停，暂停时就会停下。
	process_mode = Node.PROCESS_MODE_ALWAYS
	$Player.process_mode = Node.PROCESS_MODE_PAUSABLE

	# 暂停菜单只在暂停时工作，但暂停状态下仍然能够响应输入。
	pause_menu.process_mode = Node.PROCESS_MODE_WHEN_PAUSED

	resume_button.pressed.connect(_set_paused.bind(false))
	quit_button.pressed.connect(_on_quit_pressed)
	volume.value_changed.connect(_on_volume_changed)
	fullscreen.toggled.connect(_on_fullscreen_toggled)

	_load_settings()
	_apply_volume(volume.value)
	vol_label.text = "音量：%d%%" % int(volume.value)
	fullscreen.set_pressed_no_signal(fullscreen.button_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_set_paused(not get_tree().paused)


func _set_paused(paused: bool) -> void:
	get_tree().paused = paused
	pause_menu.visible = paused


func _on_volume_changed(value: float) -> void:
	_apply_volume(value)
	vol_label.text = "音量：%d%%" % int(value)
	_save_settings()


func _apply_volume(value: float) -> void:
	# 已实现：线性 0~100 → 分贝
	var linear: float = clampf(value / 100.0, 0.0001, 1.0)
	var db: float = linear_to_db(linear)
	AudioServer.set_bus_volume_db(0, db)
	AudioServer.set_bus_mute(0, value <= 0.0)


func _on_fullscreen_toggled(on: bool) -> void:
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if on else DisplayServer.WINDOW_MODE_WINDOWED
	)
	_save_settings()


func _save_settings() -> void:
	# 已实现：把设置写到 user://settings.json
	var data := {"volume": volume.value, "fullscreen": fullscreen.button_pressed}
	var f := FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(data, "\t"))
		f.close()


func _load_settings() -> void:
	# 已实现：读设置（不存在就保持默认）
	if not FileAccess.file_exists(SETTINGS_PATH):
		return
	var d = JSON.parse_string(FileAccess.get_file_as_string(SETTINGS_PATH))
	if d is Dictionary:
		volume.set_value_no_signal(float(d.get("volume", 80.0)))
		fullscreen.set_pressed_no_signal(bool(d.get("fullscreen", false)))
		vol_label.text = "音量：%d%%" % int(volume.value)


func _on_quit_pressed() -> void:
	_save_settings()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main.tscn")
