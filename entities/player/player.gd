extends CharacterBody2D
class_name Player

@export var bullet_scene : PackedScene

var max_health : float = 100
var health : float = 100

const SPEED = 300.0
var modifiers : Array[Modifier] = []


func _physics_process(delta: float) -> void:
	
	var movement : Vector2 = Vector2(Input.get_axis("left","right"), Input.get_axis("up","down")).normalized()
	velocity = movement * SPEED
	
	if Input.is_action_pressed("shoot"):
		shoot()

	move_and_slide()


func shoot() -> void:
	var bullet : Bullet = bullet_scene.instantiate()
	bullet.position = $"Gun/Gun Tip".global_position
	bullet.direction = (get_global_mouse_position() - position).normalized()
	for modifier in modifiers:
		modifier.apply_to_bullet(bullet)
	add_sibling(bullet)
