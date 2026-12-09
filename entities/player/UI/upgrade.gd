extends Control
class_name Upgrade
## The panels which show you your upgrade.

var modifier : Modifier

signal clicked_on(_modifier)

func set_modifier(_modifier : Modifier):
	# set_icon(_modifier.icon)
	set_flavour_text(_modifier.description)
	set_text(_modifier.name)
	modifier = _modifier

func set_icon(icon : Texture2D) -> void:
	$MarginContainer/Panel/Sprite2D.texture = icon

func set_flavour_text(text : String) -> void:
	$MarginContainer/Panel/Label2.bbcode_text = text

func set_text(text : String) -> void:
	
	$MarginContainer/Panel/Label.text = text

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			accept_event()
			print("Clicked")
			clicked_on.emit(modifier)
