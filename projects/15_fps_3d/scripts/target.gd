extends StaticBody3D
## 靶子（已实现）：被打中会变色 + 计数

@export var target_name: String = "靶子"

var hits: int = 0
var _base_color: Color = Color(0.45, 0.5, 0.6)


func _ready() -> void:
	add_to_group("target")
	var mesh := $Mesh as MeshInstance3D
	var mat := StandardMaterial3D.new()
	mat.albedo_color = _base_color
	mesh.material_override = mat


func hit() -> void:
	hits += 1
	var mat := ($Mesh as MeshInstance3D).material_override as StandardMaterial3D
	var tw := create_tween()
	tw.tween_property(mat, "albedo_color", Color(1.0, 0.6, 0.15), 0.06)
	tw.tween_property(mat, "albedo_color", _base_color, 0.25)
