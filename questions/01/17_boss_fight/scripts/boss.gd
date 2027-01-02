extends Area2D
## 第 17 题：Boss（阶段 + 弹幕）
##
## 知识点：血量阈值切阶段、环形弹幕生成、Area2D 命中回调、Timer 驱动攻击
## 参考：SakuyaCN/TowDownGame（俯视射击）、godot-demo-projects/2d/dodge_the_creeps

const BULLET_SCENE := preload("res://scenes/boss_bullet.tscn")

@export var max_hp: int = 200
@export var ring_count: int = 14

var hp: int = 200
var phase: int = 1
var defeated: bool = false

@onready var attack_timer: Timer = $AttackTimer


func _ready() -> void:
	add_to_group("boss")
	hp = max_hp
	area_entered.connect(_on_area_entered)
	attack_timer.timeout.connect(_on_attack_timer_timeout)
	attack_timer.start()


func _on_area_entered(area: Area2D) -> void:
	# 玩家子弹是 Area2D，所以是 area_entered（不是 body_entered）
	if area.is_in_group("player_bullet"):
		take_damage(area.damage)
		area.queue_free()


func take_damage(amount: int) -> void:
	if defeated:
		return
	hp = maxi(0, hp - amount)

	# 阶段只升不降：第一次跌破 50% 才进入二阶段
	if phase == 1 and hp <= max_hp * 0.5:
		phase = 2
		attack_timer.wait_time = 1.0
		ring_count = 20
		attack_timer.start()

	var main := get_tree().get_first_node_in_group("battle")
	if main:
		main.update_hud()

	if hp == 0:
		defeated = true
		attack_timer.stop()
		if main:
			main.game_over(true)


func _on_attack_timer_timeout() -> void:
	if defeated:
		return
	for i in ring_count:
		var angle := TAU * float(i) / float(ring_count) + randf_range(-0.05, 0.05)
		var b := BULLET_SCENE.instantiate()
		b.direction = Vector2.RIGHT.rotated(angle)
		b.speed = 200.0 if phase == 1 else 280.0
		# 子弹挂在 Main 下（不能挂 Boss 下），并显式可暂停
		b.process_mode = Node.PROCESS_MODE_PAUSABLE
		get_parent().add_child(b)
		b.global_position = global_position
