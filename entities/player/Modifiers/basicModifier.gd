extends Modifier
class_name BasicModifier

## Can be positive or negative. Added to the stat. Positive = more health
@export var healthBonus : float
## Can be positive or negative. Added to the stat. Positive = more damage
@export var damageBonus : float
## Can be positive or negative. Added to the stat. Positive = longer reload
@export var reloadBonus : float

func on_take_modifier(player : Player) -> void:
	player.health += healthBonus
	player.reload_speed += reloadBonus

func apply_to_bullet(bullet : Bullet) -> void:
	bullet.damage += damageBonus
