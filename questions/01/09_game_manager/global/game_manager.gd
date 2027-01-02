extends Node
## 全局游戏管理器（Autoload 单例，名字叫 Game）
##
## 它管三件事：
##   1) 跨场景的全局数据（分数、当前关卡、生命）
##   2) 场景切换（统一入口，避免每个场景各写一套 change_scene）
##   3) 全局信号（谁想听分数变化，连这里就行，不用互相找节点）
##
## 全局信号（已声明好，你要做的是「在对的时机 emit」）
signal score_changed(new_score: int)
signal level_loaded(level_index: int, level_name: String)

const LEVELS: Array[String] = [
	"res://scenes/level_1.tscn",
	"res://scenes/level_2.tscn",
]

var score: int = 0
var level_index: int = 0


func add_score(amount: int) -> void:
	score += amount
	score_changed.emit(score)


func reset_run() -> void:
	score = 0
	level_index = 0
	score_changed.emit(score)


func goto_level(index: int, spawn_next: bool = false) -> void:
	if index < 0 or index >= LEVELS.size():
		push_warning("没有第 %d 关" % index)
		return
	level_index = index
	get_tree().change_scene_to_file(LEVELS[index])
	# change_scene_to_file 是延迟切换，等一帧让新场景完成 _ready 再广播
	await get_tree().process_frame
	level_loaded.emit(level_index, LEVELS[level_index])
