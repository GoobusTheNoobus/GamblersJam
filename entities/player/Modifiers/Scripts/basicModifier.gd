extends Modifier
class_name BasicModifier

## Can be positive or negative. Added to the stat. Positive = more health
@export var healthBonus : float
## Can be positive or negative. Added to the stat. Positive = more health
@export var maxHealthBonus : float
## Can be positive or negative. Added to the stat. Positive = more damage
@export var damageBonus : float
## Can be positive or negative. Added to the stat. Positive = longer reload
@export var reloadBonus : float
## How many more times the bullet can pierce
@export var pierceBonus : int

func on_take_modifier(player : Player) -> void:
	player.health += healthBonus
	player.max_health += maxHealthBonus
	player.health = min(player.health, player.max_health)
	player.reload_speed += reloadBonus

func apply_to_bullet(bullet : Bullet, player : Player) -> void:
	bullet.damage += damageBonus
	bullet.damage = max(bullet.damage, 1)
	bullet.pierce_count += pierceBonus
	bullet.pierce_count = max(bullet.pierce_count, 1)
