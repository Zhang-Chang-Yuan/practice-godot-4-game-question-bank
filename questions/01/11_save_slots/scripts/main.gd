extends Control
## 第 11 题：多存档槽（保存 / 读取 / 删除 + 元数据预览）
##
## 知识点：user:// 文件命名约定、JSON、时间戳、动态生成 UI 行、
##         把「数据」和「界面」分开（存档是数据，槽位行是展示）
## 参考：statico/godot-roguelike-example（Godot 4 Roguelike 的存档与进度）

const SLOT_COUNT := 3
const SLOT_PATH := "user://slot_%d.json"

@onready var slots_box: VBoxContainer = %Slots
@onready var state_label: Label = %State
@onready var play_button: Button = %Play
@onready var hint: Label = %Hint

## 当前游玩进度（本题目不真的做关卡，用数字模拟）
var progress: Dictionary = {"level": 1, "score": 0, "seconds": 0}

var _row_labels: Array[Label] = []


func _ready() -> void:
	play_button.pressed.connect(_on_play)
	_build_rows()
	_refresh_state()
	hint.text = "先点「模拟玩一会儿」，再保存到任意槽位"


func _build_rows() -> void:
	# 已实现：生成 3 行槽位（每行：信息 Label + 保存/读取/删除 按钮）
	for i in SLOT_COUNT:
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)

		var info := Label.new()
		info.custom_minimum_size = Vector2(420, 36)
		info.text = ""
		row.add_child(info)
		_row_labels.append(info)

		var btn_save := Button.new()
		btn_save.text = "保存"
		btn_save.custom_minimum_size = Vector2(88, 36)
		btn_save.pressed.connect(_on_save_pressed.bind(i))
		row.add_child(btn_save)

		var btn_load := Button.new()
		btn_load.text = "读取"
		btn_load.custom_minimum_size = Vector2(88, 36)
		btn_load.pressed.connect(_on_load_pressed.bind(i))
		row.add_child(btn_load)

		var btn_del := Button.new()
		btn_del.text = "删除"
		btn_del.custom_minimum_size = Vector2(88, 36)
		btn_del.pressed.connect(_on_delete_pressed.bind(i))
		row.add_child(btn_del)

		slots_box.add_child(row)

	_refresh_all()


func _on_play() -> void:
	progress["seconds"] = int(progress["seconds"]) + 15
	progress["score"] = int(progress["score"]) + 120
	if int(progress["seconds"]) % 60 == 0:
		progress["level"] = int(progress["level"]) + 1
	_refresh_state()


func _refresh_state() -> void:
	state_label.text = "当前进度：第 %d 关 · 得分 %d · 游玩 %d 秒" % [
		int(progress.get("level", 1)), int(progress.get("score", 0)), int(progress.get("seconds", 0))
	]


func _slot_file(i: int) -> String:
	return SLOT_PATH % i


func _on_save_pressed(i: int) -> void:
	var data: Dictionary = progress.duplicate()
	data["saved_at"] = Time.get_datetime_string_from_system(false, true)
	var f := FileAccess.open(_slot_file(i), FileAccess.WRITE)
	if f == null:
		hint.text = "写文件失败"
		return
	f.store_string(JSON.stringify(data, "\t"))
	f.close()
	_refresh_all()
	hint.text = "已保存到槽 %d" % (i + 1)


func _on_load_pressed(i: int) -> void:
	var path := _slot_file(i)
	if not FileAccess.file_exists(path):
		hint.text = "槽 %d 是空的" % (i + 1)
		return
	var d = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not (d is Dictionary):
		hint.text = "槽 %d 的存档损坏" % (i + 1)
		return
	progress = {
		"level": int(d.get("level", 1)),
		"score": int(d.get("score", 0)),
		"seconds": int(d.get("seconds", 0)),
	}
	_refresh_state()
	hint.text = "已读取槽 %d" % (i + 1)


func _on_delete_pressed(i: int) -> void:
	var path := _slot_file(i)
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
	_refresh_all()
	hint.text = "已删除槽 %d" % (i + 1)


func _refresh_all() -> void:
	for i in _row_labels.size():
		var path := _slot_file(i)
		if not FileAccess.file_exists(path):
			_row_labels[i].text = "槽 %d　空" % (i + 1)
			continue
		var d = JSON.parse_string(FileAccess.get_file_as_string(path))
		if not (d is Dictionary):
			_row_labels[i].text = "槽 %d　存档损坏" % (i + 1)
			continue
		var seconds := int(d.get("seconds", 0))
		var mm := int(seconds / 60)
		var ss := seconds % 60
		_row_labels[i].text = "槽 %d　第 %d 关 · 得分 %d · %02d:%02d · %s" % [
			i + 1,
			int(d.get("level", 1)),
			int(d.get("score", 0)),
			mm,
			ss,
			str(d.get("saved_at", "")),
		]
