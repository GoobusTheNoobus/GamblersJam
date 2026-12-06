extends VBoxContainer

# connects on hovered events of buttons to this script
func _ready() -> void:
	$PlayControl/Play.mouse_entered.connect(
		func():apply_hover_effects($PlayControl/Play)
	)
	$LoadControl/Load.mouse_entered.connect(
		func():apply_hover_effects($LoadControl/Load)
	)
	$ConfigureControl/Configure.mouse_entered.connect(
		func():apply_hover_effects($ConfigureControl/Configure)
	)
	$QuitControl/Quit.mouse_entered.connect(
		func():apply_hover_effects($QuitControl/Quit)
	)
	
	$PlayControl/Play.mouse_exited.connect(
		func():apply_unhover_effects($PlayControl/Play)
	)
	$LoadControl/Load.mouse_exited.connect(
		func():apply_unhover_effects($LoadControl/Load)
	)
	$ConfigureControl/Configure.mouse_exited.connect(
		func():apply_unhover_effects($ConfigureControl/Configure)
	)
	$QuitControl/Quit.mouse_exited.connect(
		func():apply_unhover_effects($QuitControl/Quit)
	)
	
	# quit
	$QuitControl/Quit.pressed.connect(
		func():get_tree().quit()
	)

func apply_hover_effects(thing: Button) -> void:
	thing.text = "- " + thing.text + " -"

func apply_unhover_effects(thing: Button) -> void:
	thing.text = thing.text.trim_prefix("- ").trim_suffix(" -")
