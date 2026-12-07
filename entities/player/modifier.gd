@abstract
extends Resource
class_name Modifier
## Base class for modifiers (e.g. upgrades)
## All of these methods are placeholders and take
## the player as input to make implementing things easier
## (i.e. can access player health directly)

## This function checks if the player can take the modifier.
## For example, if you have a modifier which subtracts 10 health, then this 
## function would look like 
## if player.max_health >= 10 return true
@abstract
func can_take_modifier(player : Player) -> bool

## This function should be called when you take the modifier.
## For one-off things like "lose 10 health" or something like that
func on_take_modifier(player : Player) -> void:
	pass

## This function applies to all bullets you shoot while you
## have this modifier.
func apply_to_bullet(bullet : Bullet) -> void:
	pass

## This function is called when you run out of ammo.
func reload(player : Player) -> void:
	pass

## Called when you shoot your first shot in a mag
func first_shot(player : Player) -> void:
	pass

## Called when you shoot your last shot in a mag
func last_shot(player : Player) -> void:
	pass

func take_damage(player : Player) -> void:
	pass
