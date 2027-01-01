extends Node2D
## 第 13 题：地牢地图 + AStarGrid2D
##
## 已实现：地图数据、绘制、坐标换算（给你当参照）
## 你要做：把 astar 建起来（V13-1）

const GRID_W := 16
const GRID_H := 9
const CELL := 60.0
const ORIGIN := Vector2(8, 56)

## 1 = 墙
const MAP: Array[String] = [
	"................",
	"..####....####..",
	"..#.........#...",
	"..#..###....#...",
	".....#.........#",
	"..#..#..####....",
	"..#.............",
	"..####....###...",
	"................",
]

var astar: AStarGrid2D


func _ready() -> void:
	add_to_group("dungeon")
	# TODO V13-1：建 AStarGrid2D 并把墙标成不可走
	#   astar = AStarGrid2D.new()
	#   astar.region = Rect2i(0, 0, GRID_W, GRID_H)
	#   astar.cell_size = Vector2(CELL, CELL)
	#   astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	#   astar.update()
	#   for y in GRID_H:
	#       for x in GRID_W:
	#           if MAP[y][x] == "#":
	#               astar.set_point_solid(Vector2i(x, y), true)
	#   顺序：先 region/cell_size 再 update()，最后 set_point_solid
	push_warning("TODO V13-1：astar 还没建")


func world_to_cell(p: Vector2) -> Vector2i:
	var local := (p - ORIGIN) / CELL
	return Vector2i(floori(local.x), floori(local.y))


func cell_to_world(c: Vector2i) -> Vector2:
	return ORIGIN + (Vector2(c) + Vector2(0.5, 0.5)) * CELL


func _draw() -> void:
	# 已实现：画网格与墙
	for y in GRID_H:
		for x in GRID_W:
			var r := Rect2(ORIGIN + Vector2(x, y) * CELL, Vector2(CELL, CELL))
			if MAP[y][x] == "#":
				draw_rect(r.grow(-1), Color(0.32, 0.34, 0.4))
			else:
				draw_rect(r.grow(-1), Color(0.13, 0.14, 0.18), false, 1.0)
