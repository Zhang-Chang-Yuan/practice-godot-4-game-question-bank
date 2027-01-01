extends Control
## 第 16 题：四键节奏游戏的判定
##
## 玩法：音符从上方落下，落到判定线（y=520）时按对应键，越准分越高。
##   轨道 0/1/2/3 对应按键 D / F / J / K
## 判定窗口（像素，音符中心与判定线的距离）：
##   |d| <= 18  → PERFECT（300 分）
##   |d| <= 45  → GOOD（150 分）
##   |d| <= 80  → BAD（50 分，断连击）
##   超过 80 没打  → MISS（断连击）
## 参考：bonjorno7/ExampleRhythmGame（Godot 4 节奏游戏参考实现）、2d/dodge_the_creeps 的循环结构

const NOTE_SCENE := preload("res://scenes/note.tscn")

const LANE_W := 116.0
const LANE_GAP := 40.0
const LANE_Y := 40.0
const JUDGE_Y := 520.0
const KEY_OF_LANE: Array[int] = [KEY_D, KEY_F, KEY_J, KEY_K]
const LANE_LABEL: Array[String] = ["D", "F", "J", "K"]

## 谱面： [时间(秒), 轨道]
const CHART: Array = [
	[1.00, 0], [1.50, 1], [2.00, 2], [2.50, 3],
	[3.20, 0], [3.20, 3], [3.70, 1], [3.70, 2],
	[4.40, 0], [4.65, 1], [4.90, 2], [5.15, 3],
	[5.80, 1], [6.10, 1], [6.40, 2], [6.40, 0],
	[7.20, 3], [7.45, 2], [7.70, 1], [7.95, 0],
	[8.60, 0], [8.60, 1], [8.60, 2], [8.60, 3],
]

@onready var notes_root: Control = %Notes
@onready var score_label: Label = %Score
@onready var combo_label: Label = %Combo
@onready var judge_label: Label = %Judge
@onready var hint: Label = %Hint

var clock: float = 0.0
var next_index: int = 0
var score: int = 0
var combo: int = 0
var max_combo: int = 0
var counts: Dictionary = {"PERFECT": 0, "GOOD": 0, "BAD": 0, "MISS": 0}
var finished: bool = false


func _process(delta: float) -> void:
	if finished:
		return
	clock += delta
	_spawn_due_notes()
	_check_missed()


func _spawn_due_notes() -> void:
	# TODO V16-1：按谱面时间生成音符
	#   音符要在「提前 1 秒」出现，这样它才有时间落到判定线：
	#   while next_index < CHART.size() and CHART[next_index][0] - 1.0 <= clock:
	#       var t: float = CHART[next_index][0]
	#       var lane: int = CHART[next_index][1]
	#       var n := NOTE_SCENE.instantiate()
	#       n.lane = lane
	#       n.position = Vector2(LANE_Y + lane * (LANE_W + LANE_GAP) + 4.0, -40.0)
	#       n.color = LANE_COLORS[lane]
	#       n.set_meta("hit_time", t)
	#       notes_root.add_child(n)
	#       next_index += 1
	#   提示：用 while 而不是 if，因为同一时刻可能有多个音符
	if next_index == 0 and clock > 1.0:
		hint.text = "TODO V16-1：音符还没生成（应该是从上方掉下来）"


func _check_missed() -> void:
	# 已实现：过了判定线太远还算没打，就判 MISS
	for n in notes_root.get_children():
		if n.judged:
			continue
		if n.position.y - 13.0 > JUDGE_Y + 80.0:
			n.judged = true
			_judge_result("MISS")
			n.queue_free()
	if next_index >= CHART.size() and notes_root.get_child_count() == 0:
		_finish()


func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey) or not event.pressed or event.echo:
		return
	for lane in KEY_OF_LANE.size():
		if event.keycode == KEY_OF_LANE[lane]:
			_hit_lane(lane)
			return


func _hit_lane(lane: int) -> void:
	# TODO V16-2：按键判定
	#   var best: Node = null
	#   var best_d: float = 9999.0
	#   for n in notes_root.get_children():
	#       if n.judged or n.lane != lane: continue
	#       var d: float = absf((n.position.y + 13.0) - JUDGE_Y)
	#       if d < best_d: best_d = d; best = n
	#   if best == null:
	#       空打：什么都不做（也可以扣连击，自己定）
	#       return
	#   best.judged = true
	#   if best_d <= 18.0: _judge_result("PERFECT")
	#   elif best_d <= 45.0: _judge_result("GOOD")
	#   elif best_d <= 80.0: _judge_result("BAD")
	#   else: return                     # 太远不算这一下
	#   best.queue_free()
	push_warning("TODO V16-2：按键还没判定")


func _judge_result(result: String) -> void:
	# 已实现：计分、连击、判定文字（你只要在 V16-2 里调它）
	counts[result] = int(counts[result]) + 1
	match result:
		"PERFECT":
			score += 300
			combo += 1
		"GOOD":
			score += 150
			combo += 1
		"BAD":
			score += 50
			combo = 0
		"MISS":
			combo = 0
	max_combo = maxi(max_combo, combo)
	judge_label.text = result
	judge_label.modulate = {
		"PERFECT": Color(0.45, 0.95, 0.85),
		"GOOD": Color(0.6, 0.85, 1.0),
		"BAD": Color(1.0, 0.8, 0.4),
		"MISS": Color(1.0, 0.45, 0.45),
	}.get(result, Color.WHITE)
	_update_hud()


func _update_hud() -> void:
	# TODO V16-3：刷新分数与连击
	#   score_label.text = "得分 %d" % score
	#   combo_label.text = ("%d COMBO" % combo) if combo >= 2 else ""
	pass


func _finish() -> void:
	# 已实现：结算（准确率算法留给你做进阶）
	finished = true
	var total: int = 0
	for k in counts: total += int(counts[k])
	var perfect: int = int(counts["PERFECT"])
	var good: int = int(counts["GOOD"])
	var bad: int = int(counts["BAD"])
	var acc: float = 0.0
	if total > 0:
		acc = (perfect * 100.0 + good * 70.0 + bad * 30.0) / total
	score_label.text = "总分 %d　准确率 %.1f%%　最大连击 %d" % [score, acc, max_combo]
	combo_label.text = ""
	judge_label.text = "DONE"


func _draw() -> void:
	# 已实现：画四条轨道、判定线、按键提示
	for lane in 4:
		var x: float = LANE_Y + lane * (LANE_W + LANE_GAP)
		draw_rect(Rect2(x, 0, LANE_W, 600), Color(0.14, 0.15, 0.2, 1.0))
		draw_rect(Rect2(x, 0, LANE_W, 600), Color(0.22, 0.24, 0.3), false, 2.0)
		draw_string(ThemeDB.fallback_font, Vector2(x + LANE_W * 0.5 - 8, 580), LANE_LABEL[lane],
			HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color(0.8, 0.85, 0.95))
	draw_line(Vector2(30, JUDGE_Y), Vector2(930, JUDGE_Y), Color(0.95, 0.75, 0.3), 3.0)


const LANE_COLORS: Array[Color] = [
	Color(0.45, 0.8, 0.98), Color(0.6, 0.95, 0.6), Color(0.95, 0.85, 0.45), Color(0.95, 0.55, 0.75),
]
