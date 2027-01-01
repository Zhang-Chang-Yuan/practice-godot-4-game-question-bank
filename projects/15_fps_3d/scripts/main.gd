extends Node3D
## 场景入口：给靶子起名字，并把命中数显示到 HUD（已实现）

@onready var targets: Node3D = %Targets
@onready var info: Label = %Info


func _ready() -> void:
	var names := ["A-01", "A-02", "B-07"]
	for i in targets.get_child_count():
		targets.get_child(i).target_name = names[i] if i < names.size() else "靶-%d" % i


func _process(_delta: float) -> void:
	if not is_instance_valid(info):
		return
	var total := 0
	for t in targets.get_children():
		total += t.hits
	info.text = "命中总数：%d" % total
