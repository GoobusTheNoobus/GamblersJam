extends Modifier

func can_take_modifier(player : Player) -> bool:
	if player.health > 10:
		return true
	else:
		return false

func on_take_modifier(player : Player) -> void:
	player.health -= 10

func apply_to_bullet(bullet : Bullet) -> void:
	bullet.damage += 10
