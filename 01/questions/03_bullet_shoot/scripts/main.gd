extends Node2D
## 场景入口：连靶子的命中回调（这部分已经写好，给你看「谁负责什么」）
##
## 结构约定：玩家只负责「开枪」；命中判定和计分放在场景根节点，
## 这样以后子弹换成激光/导弹也不用改玩家。

@onready var dummies: Node2D = %Dummies


func _ready() -> void:
	pass


## 子弹命中任意靶子时（由子弹的 area_entered 触发，这里预留给进阶项）
func register_hit(dummy: Area2D) -> void:
	dummy.hit()
