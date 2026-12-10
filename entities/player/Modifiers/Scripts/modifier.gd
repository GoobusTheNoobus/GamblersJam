@abstract
extends Resource
class_name Modifier
## Base class for modifiers (e.g. upgrades)
## All of these methods are placeholders and take
## the player as input to make implementing things easier
## (i.e. can access player health directly)

## Name of the modifier
@export var name : String
## Longer description
@export_multiline var description : String
## Icon used for the modifier
@export var icon : Texture2D

## This function should be called when you take the modifier.
## For one-off things like "lose 10 health" or something like that
func on_take_modifier(player : Player) -> void:
	pass

## This function applies to all bullets you shoot while you
## have this modifier.
func apply_to_bullet(bullet : Bullet, player : Player) -> void:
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
