extends Control
class_name UpgradeManager

@export var player : Player
@export var upgrades : Array[Modifier]

func _ready() -> void:
	var upgrades_to_give = upgrades
	upgrades_to_give.shuffle()
	upgrades_to_give = upgrades_to_give.slice(0,3)
	var i = 0
	for upgrade_slot in $MarginContainer/HBoxContainer.get_children():
		upgrade_slot.set_modifier(upgrades_to_give[i])
		i += 1
