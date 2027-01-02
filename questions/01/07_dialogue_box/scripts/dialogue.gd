extends Control
## 第 07 题：对话系统（打字机 + 分支选项）
##
## 知识点：RichTextLabel.visible_ratio、Tween 做逐字显示、JSON 数据结构、
##         动态生成按钮、状态（当前节点 / 是否正在打字）
## 参考：hohfchns/DialogueQuest（Godot 4 对话系统）、godot-demo-projects/2d/role_playing_game

const DATA_PATH := "res://data/dialogue.json"
const CHARS_PER_SECOND := 28.0

@onready var speaker_label: Label = %Speaker
@onready var text_label: RichTextLabel = %Text
@onready var choices_box: VBoxContainer = %Choices
@onready var tip: Label = %Tip

var data: Dictionary = {}
var current_id: String = ""
var typing: bool = false
var _type_tween: Tween


func _ready() -> void:
	var raw := FileAccess.get_file_as_string(DATA_PATH)
	if raw.is_empty():
		push_error("找不到剧情数据：" + DATA_PATH)
		return
	var parsed = JSON.parse_string(raw)
	if not (parsed is Dictionary):
		push_error("剧情 JSON 解析失败：" + DATA_PATH)
		return
	data = parsed
	if not data.has("nodes") or not (data["nodes"] is Dictionary):
		push_error("剧情 JSON 缺少 nodes 字段")
		return
	current_id = str(data.get("start", ""))
	if current_id.is_empty():
		_end()
		return
	_show_node(current_id)


func _show_node(node_id: String) -> void:
	# 已实现：把一条对话显示出来（含分支按钮的生成），你只需要在 V07-1 里调用它
	if node_id == "" or not data.has("nodes"):
		_end()
		return
	var nodes: Dictionary = data["nodes"]
	if not nodes.has(node_id):
		push_error("剧情节点不存在：" + node_id)
		_end()
		return

	current_id = node_id
	var node: Dictionary = nodes[node_id]
	speaker_label.text = str(node.get("speaker", ""))
	_clear_choices()

	if _type_tween != null and _type_tween.is_valid():
		_type_tween.kill()
	text_label.text = str(node.get("text", ""))
	text_label.visible_ratio = 0.0
	typing = true
	var chars := text_label.get_total_character_count()
	var duration := maxf(float(chars) / CHARS_PER_SECOND, 0.01)
	_type_tween = create_tween()
	_type_tween.tween_property(text_label, "visible_ratio", 1.0, duration)
	_type_tween.finished.connect(_on_typing_finished.bind(node))


func _on_typing_finished(node: Dictionary) -> void:
	typing = false
	_show_choices(node)


func _show_choices(node: Dictionary) -> void:
	# 已实现：有分支就生成按钮，没分支就显示「继续」提示
	if node.has("choices"):
		tip.text = "选择一个"
		var choices: Array = node["choices"]
		for i in choices.size():
			var btn := Button.new()
			btn.text = str(choices[i].get("text", "选项 %d" % (i + 1)))
			btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
			btn.pressed.connect(_on_choice_pressed.bind(choices[i]))
			choices_box.add_child(btn)
	else:
		tip.text = "空格 / 点击继续"


func _on_choice_pressed(choice: Dictionary) -> void:
	_show_node(str(choice.get("next", "")))


func _unhandled_input(event: InputEvent) -> void:
	var advance: bool = event.is_action_pressed("ui_accept") or (
		event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT
	)
	if not advance:
		return
	if not data.has("nodes"):
		return

	if typing:
		if _type_tween != null and _type_tween.is_valid():
			_type_tween.kill()
		text_label.visible_ratio = 1.0
		typing = false
		_show_choices(data["nodes"][current_id])
		return

	var n: Dictionary = data.get("nodes", {}).get(current_id, {})
	if not n.has("choices"):
		_show_node(str(n.get("next", "")))


func _clear_choices() -> void:
	for c in choices_box.get_children():
		c.queue_free()


func _end() -> void:
	speaker_label.text = ""
	text_label.text = "[i]对话结束[/i]"
	text_label.visible_ratio = 1.0
	typing = false
	tip.text = ""
