extends Control
## 占位关卡：按 Esc 回主菜单（这段给你，说明场景可以双向切换）


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://scenes/main.tscn")
