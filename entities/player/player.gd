extends CharacterBody2D
class_name Player

@export var bullet_scene : PackedScene
@export var reload_speed : float = 0.1
@export var offload_speed : float = 0.5
@export var max_ammo : int = 10

var upgrade_scene : PackedScene = load("res://entities/player/UI/upgrades.tscn")

var max_health : float = 100
var health : float = 100

var xp : float = 0 : 
	set(value):
		if value >= xp_to_next_level:
			xp = 0
			xp_to_next_level = level * 3
			level += 1
var xp_to_next_level : float = 10
var level : int = 0 :
	set(value):
		var upgrades = upgrade_scene.instantiate()
		add_child(upgrades)

const SPEED = 300.0
var modifiers : Array[Modifier] = []

var reload_counter : float = 0
var offload_counter : float = 0
var ammo : int = 6

func _physics_process(delta: float) -> void:
	
	var movement : Vector2 = Vector2(Input.get_axis("left","right"), Input.get_axis("up","down")).normalized()
	velocity = movement * SPEED
	
	if Input.is_action_pressed("shoot"):
		if ammo > 0:
			if offload_counter > offload_speed:
				if ammo == max_ammo:
					for modifier in modifiers:
						modifier.first_shot(self)
				ammo -= 1
				shoot()
				offload_counter = 0
	offload_counter += delta
	if ammo == 0:
		reload_counter += delta
	if reload_counter > reload_speed:
		ammo = max_ammo
		reload_counter = 0

	move_and_slide()


func shoot() -> void:
	var bullet : Bullet = bullet_scene.instantiate()
	bullet.position = $"Gun/Gun Tip".global_position
	bullet.direction = (get_global_mouse_position() - position).normalized()
	for modifier in modifiers:
		modifier.apply_to_bullet(bullet, self)
	add_sibling(bullet)
