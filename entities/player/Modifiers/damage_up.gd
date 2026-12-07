extends Modifier

func can_take_modifier(player : Player) -> bool:
	if player.health > 10:
		return true
	else:
		return false

func on_take_modifier(player : Player) -> void:
	player.max_health -= 10
	player.health = min(player.health, player.max_health)

func apply_to_bullet(bullet : Bullet) -> void:
	bullet.damage += 10
