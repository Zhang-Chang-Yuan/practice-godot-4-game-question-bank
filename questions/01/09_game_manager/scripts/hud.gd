extends CanvasLayer
## HUD（第 09 题让你把它接到全局信号上）

@onready var score_label: Label = %ScoreLabel
@onready var level_label: Label = %LevelLabel
@onready var hint: Label = %Hint


func _ready() -> void:
	Game.score_changed.connect(_on_score_changed)
	Game.level_loaded.connect(_on_level_loaded)
	# 进场先同步一次当前状态，否则初始关卡号会停留在占位文字
	_on_score_changed(Game.score)
	_on_level_loaded(Game.level_index, Game.LEVELS[Game.level_index])
	hint.text = "吃宝石 +10 分，走到金色终点进入下一关"


func _on_score_changed(new_score: int) -> void:
	score_label.text = "得分 %d" % new_score


func _on_level_loaded(index: int, _level_path: String) -> void:
	level_label.text = "第 %d 关" % (index + 1)
