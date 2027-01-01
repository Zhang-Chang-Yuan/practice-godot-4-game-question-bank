extends Node2D
## 第 17 题：Boss 战关卡（结算 + 最佳成绩存档）
##
## 已实现：HUD 刷新、胜负流程骨架
## 你要做：结算逻辑与存档（V17-3 / V17-4）

const SAVE_PATH := "user://boss_best.json"

@onready var player: CharacterBody2D = %Player
@onready var boss: Area2D = %Boss
@onready var boss_bar: ProgressBar = %BossBar
@onready var hp_label: Label = %HpLabel
@onready var result_label: Label = %Result
@onready var hint: Label = %Hint

var best_score: int = 0
var score: int = 0
var playing: bool = true


func _ready() -> void:
	add_to_group("battle")
	# 结算后会把场景树暂停；设成 ALWAYS 才能继续响应 R 重开
	process_mode = Node.PROCESS_MODE_ALWAYS
	best_score = _load_best()
	update_hud()


func _process(_delta: float) -> void:
	if playing and is_instance_valid(boss):
		score += 1        # 存活即得分（简单起见）


func update_hud() -> void:
	if is_instance_valid(boss):
		boss_bar.max_value = boss.max_hp
		boss_bar.value = boss.hp
	if is_instance_valid(player):
		hp_label.text = "HP %d" % player.hp


func game_over(win: bool) -> void:
	# TODO V17-3：结算
	#   if not playing: return
	#   playing = false
	#   result_label.text = "胜利！得分 %d（最佳 %d）" % [score, maxi(best_score, score)]
	#   if score > best_score:
	#       best_score = score
	#       _save_best(best_score)
	#   get_tree().paused = true
	#   暂停后仍能按 R 重开：Main 已经在 _ready 里设了 PROCESS_MODE_ALWAYS（不用你管）
	push_warning("TODO V17-3：结算还没写")


func _input(event: InputEvent) -> void:
	# 已实现：R 重开（用 _input 而不是 _unhandled_input，暂停时也能响应）
	if event is InputEventKey and event.pressed and event.keycode == KEY_R:
		get_tree().paused = false
		get_tree().reload_current_scene()


func _load_best() -> int:
	# TODO V17-4：读最佳成绩
	if not FileAccess.file_exists(SAVE_PATH):
		return 0
	var d = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if d is Dictionary:
		return int(d.get("best", 0))
	return 0


func _save_best(value: int) -> void:
	# 已实现：写最佳成绩
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify({"best": value}, "\t"))
		f.close()
