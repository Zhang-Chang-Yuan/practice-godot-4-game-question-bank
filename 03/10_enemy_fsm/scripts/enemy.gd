extends CharacterBody2D
## 敌人本体：只提供「能力」（能否看见、攻击距离），决策交给状态机

@export var attack_range: float = 70.0

@onready var vision: Area2D = $Vision
@onready var body_visual: Polygon2D = $Body

var _visible_players: Array[Node2D] = []


func _ready() -> void:
	add_to_group("enemy")
	# 玩家引用存在场景变量里，状态机通过 %PlayerRef 取（场景里已设好）
	vision.body_entered.connect(_on_vision_entered)
	vision.body_exited.connect(_on_vision_exited)


func _physics_process(_delta: float) -> void:
	# 由状态机驱动移动；这里只加一点"重力感"之外的处理（本题地面平坦，不做重力）
	pass


func can_see(player: Node2D) -> bool:
	return _visible_players.has(player)


func _on_vision_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		_visible_players.append(body)


func _on_vision_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		_visible_players.erase(body)


func flash() -> void:
	var tw := create_tween()
	tw.tween_property(body_visual, "modulate", Color(2, 2, 2), 0.06)
	tw.tween_property(body_visual, "modulate", Color.WHITE, 0.14)
