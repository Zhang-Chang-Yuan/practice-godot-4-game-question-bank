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
	# TODO V02-1：给每枚金币连上「玩家进来」的信号
	#   for coin in coins.get_children():
	#       coin.body_entered.connect(_on_coin_body_entered.bind(coin))
	# 注意：玩家是 CharacterBody2D，所以信号是 body_entered（不是 area_entered）
	hint.text = "TODO V02-1：金币信号还没连"


func _on_coin_body_entered(body: Node2D, coin: Area2D) -> void:
	# TODO V02-2：判断是不是玩家、金币是否已被吃
	#   if not body.is_in_group("player"): return
	#   if coin.collected: return
	#   coin.collected = true
	# 然后：
	#   - 播声音：$Player/Bell.stream = Sfx.beep(1046.0); $Player/Bell.play()
	#   - 金币消失：coin.queue_free()（想好看可以先 tw 一个放大淡出再 free）
	#   - collected += 1，调 _refresh_ui()
	push_warning("TODO V02-2：吃到金币的处理还没写")


func _refresh_ui() -> void:
	# TODO V02-3：刷新 HUD
	#   score_label.text = "金币：%d / %d" % [collected, total_coins]
	#   全部吃完时 hint 显示「全部收集完成！」
	pass
