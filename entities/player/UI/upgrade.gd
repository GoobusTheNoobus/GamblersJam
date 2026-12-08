extends Control
class_name Upgrade
## The panels which show you your upgrade.

signal clicked_on

func set_icon(icon : Texture2D) -> void:
	$MarginContainer/Panel/Sprite2D.texture = icon

func set_flavour_text(text : String) -> void:
	$MarginContainer/Panel/Label2.text = text

func set_text(text : String) -> void:
	$MarginContainer/Panel/Label.text = text

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			accept_event()
			clicked_on.emit()
