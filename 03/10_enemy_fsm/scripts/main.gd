extends Node2D
## 场景入口：把玩家引用交给状态机 + 提供一个 HUD 更新方法

@onready var player: CharacterBody2D = %Player
@onready var hp_label: Label = %HP


func _ready() -> void:
	add_to_group("hud")
	# 让所有状态机都能用 %PlayerRef 找到玩家
	player.add_to_group("player")


func update_hp(hp: int) -> void:
	hp_label.text = "HP %d" % hp
