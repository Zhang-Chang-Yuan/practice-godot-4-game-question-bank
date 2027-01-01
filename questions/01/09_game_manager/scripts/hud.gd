extends CanvasLayer
## HUD（第 09 题让你把它接到全局信号上）

@onready var score_label: Label = %ScoreLabel
@onready var level_label: Label = %LevelLabel
@onready var hint: Label = %Hint


func _ready() -> void:
	# TODO V09-4：监听 Game 的信号
	#   Game.score_changed.connect(_on_score_changed)
	#   Game.level_loaded.connect(_on_level_loaded)
	#   _on_score_changed(Game.score)      # 进场先同步一次当前分数
	hint.text = "TODO V09-4：HUD 还没连全局信号"


func _on_score_changed(new_score: int) -> void:
	score_label.text = "得分 %d" % new_score


func _on_level_loaded(index: int, level_path: String) -> void:
	level_label.text = "第 %d 关" % (index + 1)
