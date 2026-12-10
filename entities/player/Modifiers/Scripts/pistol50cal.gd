extends Modifier
class_name Pistol50cal

@export var size_modifier : float
@export var damage_modifier : float
@export var pierce_modifier : int

func apply_to_bullet(bullet : Bullet, player : Player) -> void:
	if randi_range(1,5) == 1:
		bullet.range = 0
		player.health -= 5
	bullet.damage += damage_modifier
	bullet.set_size(bullet.radius * size_modifier)
	bullet.pierce_count += pierce_modifier
