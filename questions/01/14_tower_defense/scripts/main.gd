extends Node2D
## 第 14 题：塔防的关卡脚本
##
## 已实现：路点、造塔点击、金币/生命结算、HUD
## 你要做：波次生成（V14-3）　塔的索敌开火在 tower.gd（V14-1/V14-2）

const ENEMY_SCENE := preload("res://scenes/enemy.tscn")
const TOWER_SCENE := preload("res://scenes/tower.tscn")
const TOWER_COST := 40

## 敌人行进路线（像素坐标）
var waypoints: PackedVector2Array = PackedVector2Array([
	Vector2(-30, 120), Vector2(300, 120), Vector2(300, 420),
	Vector2(660, 420), Vector2(660, 200), Vector2(990, 200),
])

## 可造塔的位置
var slots: Array[Vector2] = [Vector2(180, 250), Vector2(420, 250), Vector2(430, 330), Vector2(780, 320), Vector2(760, 470)]
var _used_slots: Array[int] = []

var gold: int = 80
var lives: int = 10
var wave: int = 0
var wave_left: int = 0
var in_wave: bool = false

@onready var enemies: Node2D = %Enemies
@onready var towers: Node2D = %Towers
@onready var spawner: Timer = %Spawner
@onready var hud: Label = %HUD
@onready var hint: Label = %Hint


func _ready() -> void:
	add_to_group("level")
	spawner.timeout.connect(_on_spawn_tick)
	hint.text = "点地图上的蓝色方块造塔（40 金）"
	_start_wave()
	_refresh_hud()
	queue_redraw()


func _start_wave() -> void:
	wave += 1
	wave_left = 4 + wave * 2
	in_wave = true
	spawner.start()
	_refresh_hud()


func _on_spawn_tick() -> void:
	if wave_left <= 0:
		_end_wave()
		return

	var e := ENEMY_SCENE.instantiate()
	e.global_position = waypoints[0]
	enemies.add_child(e)
	wave_left -= 1
	_refresh_hud()

	if wave_left <= 0:
		_end_wave()


func _end_wave() -> void:
	spawner.stop()
	in_wave = false
	get_tree().create_timer(2.0).timeout.connect(_start_wave)


func pay_gold(amount: int) -> void:
	gold += amount
	_refresh_hud()


func lose_life() -> void:
	lives -= 1
	_refresh_hud()
	if lives <= 0:
		lives = 10
		gold = 80
		wave = 0
		for e in enemies.get_children():
			e.queue_free()
		for t in towers.get_children():
			t.queue_free()
		_used_slots.clear()
		queue_redraw()
		_start_wave()


func _refresh_hud() -> void:
	hud.text = "金币 %d　生命 %d　第 %d 波（剩 %d）" % [gold, lives, wave, maxi(wave_left, 0)]


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_try_build(event.position)


func _try_build(pos: Vector2) -> void:
	for i in slots.size():
		if _used_slots.has(i):
			continue
		if pos.distance_to(slots[i]) < 34.0:
			if gold < TOWER_COST:
				return
			gold -= TOWER_COST
			_used_slots.append(i)
			var t := TOWER_SCENE.instantiate()
			t.global_position = slots[i]
			towers.add_child(t)
			_refresh_hud()
			queue_redraw()
			return


func _draw() -> void:
	# 已实现：画路线和空位
	if waypoints.size() > 1:
		draw_polyline(waypoints, Color(0.3, 0.36, 0.46), 26.0)
	for i in slots.size():
		if _used_slots.has(i):
			continue
		draw_rect(Rect2(slots[i] - Vector2(26, 26), Vector2(52, 52)), Color(0.3, 0.55, 0.9, 0.45), false, 2.0)
