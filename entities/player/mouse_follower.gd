extends Node2D
class_name MouseFollower

@onready var player : Player = get_parent().get_player()

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _process(delta: float) -> void:
	position = get_viewport().get_mouse_position()
	$Label.text = str(player.ammo)
	
	if Input.is_action_just_pressed("escape"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if Input.is_action_just_pressed("shoot"):
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
