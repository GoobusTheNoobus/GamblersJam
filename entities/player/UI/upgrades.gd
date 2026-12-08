extends Control
class_name UpgradeManager

@export var player : Player
@export var upgrades : Array[Modifier]

func _ready() -> void:
	for upgrade_slot in $MarginContainer/HBoxContainer.get_children():
		pass
