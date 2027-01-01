extends Node2D
## 第 13 题：用 AStarGrid2D 追玩家
##
## 敌人自己不会算路，它向「地牢」（Main）要 astar 和坐标换算，
## 每次重算得到一串格子，然后一格一格走。
## 参考：statico/godot-roguelike-example（Godot 4 Roguelike 的敌人与地图）

@export var speed: float = 130.0
@export var repath_interval: float = 0.6

var dungeon: Node2D
var path: Array[Vector2i] = []
var path_index: int = 0
var timer: float = 0.0


func _ready() -> void:
	add_to_group("enemy")
	dungeon = get_tree().get_first_node_in_group("dungeon")


func _physics_process(delta: float) -> void:
	if dungeon == null:
		return

	timer -= delta
	if timer <= 0.0:
		timer = repath_interval
		_repath()

	_follow_path(delta)


func _repath() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return
	# TODO V13-2：向地牢要一条到玩家的路径
	#   var from: Vector2i = dungeon.world_to_cell(global_position)
	#   var to: Vector2i = dungeon.world_to_cell(player.global_position)
	#   if dungeon.astar == null: return
	#   path = dungeon.astar.get_id_path(from, to)
	#   path_index = 1 if path.size() > 1 else 0
	#   注意：地牢里 astar 的格子是 Vector2i，不是像素坐标
	pass


func _follow_path(delta: float) -> void:
	# TODO V13-3：沿路径移动
	#   if path.is_empty() or path_index >= path.size(): return
	#   var target: Vector2 = dungeon.cell_to_world(path[path_index])
	#   global_position = global_position.move_toward(target, speed * delta)
	#   if global_position.distance_to(target) < 2.0:
	#       path_index += 1
	pass
