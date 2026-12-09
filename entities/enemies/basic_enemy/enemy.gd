extends CharacterBody2D
class_name Enemy

@export var damaged_sprite : Texture2D
@export var undamaged_sprite : Texture2D

@export_group("Stats")
@export var max_health : float = 10
@export var SPEED : float = 100
var health : float :
	set(value):
		if value <= max_health / 2:
			$Enemy.texture = damaged_sprite
		if value <= 0:
			queue_free()
var player : Player

func _ready() -> void:
	$Enemy.texture = undamaged_sprite
	health = max_health

func _process(delta: float) -> void:
	velocity = (player.position - position).normalized() * SPEED
	velocity += get_soft_collision_vector() * SPEED * 0.5
	if velocity.x < 0:
		$Enemy.flip_h = true
	else:
		$Enemy.flip_h = false
	move_and_slide()

func get_soft_collision_vector() -> Vector2:
	var areas : Array[Area2D] = $Area2D.get_overlapping_areas()
	if areas.is_empty():
		return Vector2.ZERO
	var push_vector = Vector2.ZERO
	for area in areas:
		if area.global_position.distance_to(global_position) < 0.1:
			push_vector += Vector2.RIGHT.rotated(randf() * TAU)
		else:
			push_vector += (global_position - area.global_position)
	
	return push_vector.normalized()
