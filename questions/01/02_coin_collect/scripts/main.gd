extends Node2D
## 第 02 题：Area2D 拾取 + 计分 + 程序化音效
##
## 知识点：group 判定、area/body 进入信号、AudioStreamPlayer.play()、
##         节点删除时机（queue_free）、Tween 二次播放
## 参考：godot-demo-projects/2d/dodge_the_creeps（Area2D + 信号）

const Sfx := preload("res://scripts/sfx.gd")

@onready var coins: Node2D = %Coins
@onready var score_label: Label = %Score
@onready var hint: Label = %Hint

var collected: int = 0
var total_coins: int = 5


func _ready() -> void:
	total_coins = coins.get_child_count()
	# 玩家是 CharacterBody2D，因此监听金币 Area2D 的 body_entered。
	# bind(coin) 把当前这枚金币作为额外参数传进回调，避免在场景里再找。
	for coin in coins.get_children():
		coin.body_entered.connect(_on_coin_body_entered.bind(coin))
	_refresh_ui()


func _on_coin_body_entered(body: Node2D, coin: Area2D) -> void:
	if not body.is_in_group("player"):
		return
	if coin.collected:
		return
	coin.collected = true

	# 程序化合成「叮」声
	var bell := $Player/Bell as AudioStreamPlayer
	bell.stream = Sfx.beep(1046.0)
	bell.play()

	coin.queue_free()
	collected += 1
	_refresh_ui()


func _refresh_ui() -> void:
	score_label.text = "金币：%d / %d" % [collected, total_coins]
	hint.text = "全部收集完成！" if collected >= total_coins else ""
