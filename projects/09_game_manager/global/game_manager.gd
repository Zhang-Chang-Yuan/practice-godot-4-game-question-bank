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
	# TODO V09-1：加分 + 广播
	#   score += amount
	#   score_changed.emit(score)
	# 说明：宝石被吃掉时调用的就是这里。没有 emit，HUD 永远显示 0。
	pass


func reset_run() -> void:
	score = 0
	level_index = 0
	score_changed.emit(score)


func goto_level(index: int, spawn_next: bool = false) -> void:
	# TODO V09-2：切关卡
	#   if index < 0 or index >= LEVELS.size():
	#       push_warning("没有第 %d 关" % index); return
	#   level_index = index
	#   get_tree().change_scene_to_file(LEVELS[index])
	#   切完场景后要发 level_loaded 信号——注意 change_scene_to_file 是延迟生效的，
	#   想在新场景起来后再发，用 get_tree().process_frame 等一帧：
	#       await get_tree().process_frame
	#       level_loaded.emit(level_index, LEVELS[level_index])
	push_warning("TODO V09-2：关卡切换还没写")
