extends CharacterBody2D
class_name Player

const SPEED = 300.0


func _physics_process(delta: float) -> void:
	
	var movement : Vector2 = Vector2(Input.get_axis("left","right"), Input.get_axis("up","down")).normalized()
	velocity = movement * SPEED * delta

	move_and_slide()


func shoot() -> void:
	pass
