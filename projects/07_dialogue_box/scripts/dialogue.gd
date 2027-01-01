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


func _ready() -> void:
	# TODO V07-1：读剧情 JSON
	#   var raw := FileAccess.get_file_as_string(DATA_PATH)
	#   data = JSON.parse_string(raw)
	#   判空 + push_error 后 return
	#   然后 current_id = data.get("start", "") 并调 _show_node(current_id)
	push_warning("TODO V07-1：剧情还没加载")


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
	speaker_label.text = node.get("speaker", "")
	_clear_choices()

	# TODO V07-2：打字机效果
	#   text_label.text = node.get("text", "")
	#   text_label.visible_ratio = 0.0
	#   typing = true
	#   var chars := text_label.get_total_character_count()
	#   var tw := create_tween()
	#   tw.tween_property(text_label, "visible_ratio", 1.0, chars / CHARS_PER_SECOND)
	#   tw.finished.connect(func(): typing = false; _show_choices(node))
	# 注意：有 choices 的节点，选项要等打完字再出现，否则玩家会边看边点
	text_label.text = node.get("text", "")
	text_label.visible_ratio = 1.0
	_show_choices(node)


func _show_choices(node: Dictionary) -> void:
	# 已实现：有分支就生成按钮，没分支就显示「继续」提示
	if node.has("choices"):
		tip.text = "选择一个"
		var choices: Array = node["choices"]
		for i in choices.size():
			var btn := Button.new()
			btn.text = choices[i].get("text", "选项 %d" % (i + 1))
			btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
			btn.pressed.connect(_on_choice_pressed.bind(choices[i]))
			choices_box.add_child(btn)
	else:
		tip.text = "空格 / 点击继续"


func _on_choice_pressed(choice: Dictionary) -> void:
	# TODO V07-4：跳到选项指向的节点
	#   _show_node(choice.get("next", ""))
	push_warning("TODO V07-4：选项跳转还没写")


func _unhandled_input(event: InputEvent) -> void:
	# TODO V07-3：继续对话
	#   if event.is_action_pressed("ui_accept") or (event is InputEventMouseButton and event.pressed):
	#       if typing:            # 正在打字 → 直接显示全文（跳过动画）
	#           text_label.visible_ratio = 1.0
	#           typing = false
	#           _show_choices(data["nodes"][current_id])
	#           return
	#       var n: Dictionary = data.get("nodes", {}).get(current_id, {})
	#       if not n.has("choices"):
	#           _show_node(n.get("next", ""))
	pass


func _clear_choices() -> void:
	for c in choices_box.get_children():
		c.queue_free()


func _end() -> void:
	speaker_label.text = ""
	text_label.text = "[i]对话结束[/i]"
	tip.text = ""
