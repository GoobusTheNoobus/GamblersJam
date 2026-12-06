extends Control


func animate_title() -> void:
	var title = $Title
	
	# initially make it invisible and slightly off
	title.modulate.a = 0.0
	title.position.x = 0
	
	var tween := create_tween()
	tween.tween_property(
		title, 
		"position:x", 
		title.position.x + 125, 
		1.0
	).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(
		title, 
		"modulate:a", 
		1.0, 
		1.3
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	# play anim
	tween.play()
	await get_tree().create_timer(0.5).timeout
	
func animate_buttons() -> void:
	var buttons = $Buttons
	
	for button_control in buttons.get_children():
		var button = button_control.get_child(0)
		button.visible = true
		
		# initially make it invisible and slightly off
		button.position.x += 200
		button.modulate.a = 0.0
		
		var tween := create_tween()
		tween.tween_property(
			button, 
			"position:x", 
			button.position.x - 200, 
			1.0
		).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(
			button, 
			"modulate:a", 
			1.0, 
			1.3
		).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		 
		# play anim
		tween.play()
		await get_tree().create_timer(0.25).timeout
		

# animates the title, then buttons
func _ready() -> void:
	
	await animate_title()
	await animate_buttons()
	
	
	
