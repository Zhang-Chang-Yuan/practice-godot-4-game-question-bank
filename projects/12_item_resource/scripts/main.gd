extends Control
## 第 12 题：用 Resource 做物品库 + 权重随机掉落
##
## 知识点：DirAccess 扫描 .tres、ResourceLoader.load、权重随机算法、
##         RichTextLabel 的 bbcode 上色、@export 枚举
## 参考：bitbrain/pandora（Godot 4 RPG 数据管理）、
##      don-tnowe/godot-wyvernbox-inventory（带稀有度的物品系统）

const DIR_PATH := "res://resources/data"

## 稀有度 → 颜色（和 ItemData.Rarity 顺序一致）
const RARITY_COLORS: Array[Color] = [
	Color(0.78, 0.82, 0.88),   # COMMON
	Color(0.35, 0.72, 1.0),    # RARE
	Color(0.72, 0.45, 1.0),    # EPIC
	Color(1.0, 0.68, 0.2),     # LEGENDARY
]
const RARITY_NAMES: Array[String] = ["普通", "稀有", "史诗", "传说"]

@onready var loot_log: RichTextLabel = %Loot
@onready var kill_button: Button = %Kill
@onready var hint: Label = %Hint

var items: Array[ItemData] = []


func _ready() -> void:
	kill_button.pressed.connect(_on_kill_pressed)
	# TODO V12-1：扫描并加载所有物品资源
	#   var dir := DirAccess.open(DIR_PATH)
	#   if dir == null: push_error("目录打不开"); return
	#   dir.list_dir_begin()
	#   var file := dir.get_next()
	#   while file != "":
	#       if not dir.current_is_dir() and file.ends_with(".tres"):
	#           var res := ResourceLoader.load("%s/%s" % [DIR_PATH, file]) as ItemData
	#           if res != null: items.append(res)
	#       file = dir.get_next()
	#   dir.list_dir_end()
	#   加载完把 hint 清空
	push_warning("TODO V12-1：物品还没加载")


func _on_kill_pressed() -> void:
	if items.is_empty():
		return
	# TODO V12-2：按 drop_weight 权重随机抽一件
	#   算法：累加总权重 → randf() * 总权重 → 从头减，减到 < 0 就是它
	#   var total := 0.0
	#   for it in items: total += it.drop_weight
	#   var roll := randf() * total
	#   var picked: ItemData = items[0]
	#   for it in items:
	#       roll -= it.drop_weight
	#       if roll <= 0.0: picked = it; break
	push_warning("TODO V12-2：掉落抽取还没写")


func _log_drop(item: ItemData) -> void:
	# 已实现：把掉落写到日志里（带颜色）
	var color: Color = RARITY_COLORS[item.rarity]
	var line := "[color=#%s]【%s】%s[/color]　攻击力 +%d" % [
		color.to_html(false), RARITY_NAMES[item.rarity], item.display_name, item.power
	]
	loot_log.append_text(line + "\n")
