
extends Node2D
class_name Bullet

var direction : Vector2 = Vector2(1,0)
var speed : float = 1000
var pierce_count : int = 1 + 999
var damage : float = 1 + 999

## Please don't touch these properties through external scripts, they are meant to be private
var start_pos : Vector2
var trail_length : float = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trail_length = speed * 0.2
	start_pos = position
	speed += damage


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * delta * speed
	$Line2D.global_position = Vector2.ZERO
	
	if (position - start_pos).length() < trail_length:
		$Line2D.points = PackedVector2Array([position, start_pos])
	else:
		$Line2D.points = PackedVector2Array([position, position - direction * trail_length])

func set_size(radius : float):
	$Line2D.width = 2 * radius + 1
	$Sprite2D.scale = radius / 16


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.get_parent() is Enemy:
		body.get_parent().health -= damage
		pierce_count -= 1
		if pierce_count == 0:
			queue_free()
