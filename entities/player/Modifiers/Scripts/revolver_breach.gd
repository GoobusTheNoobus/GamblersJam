extends Modifier
class_name RevolverBreach

## Can be positive or negative. Added to the stat. Positive = more damage
@export var damageBonus : float
## Can be positive or negative. Added to the stat. Positive = longer reload
@export var reloadBonus : float
## How many more times the bullet can pierce
@export var pierceBonus : int

func first_shot(player : Player) -> void:
	player.ammo = 1

func on_take_modifier(player : Player) -> void:
	player.reload_speed += reloadBonus

func apply_to_bullet(bullet : Bullet, player : Player) -> void:
	bullet.damage += damageBonus
	bullet.damage = max(bullet.damage, 1)
	bullet.pierce_count += pierceBonus
	bullet.pierce_count = max(bullet.pierce_count, 1)
