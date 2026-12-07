extends Node2D

## If we have a player, the player will be a child of this node.
## Everything will be here and this scene will look somewhat like this:
## Main
##   ⊢ Background
##   ⊢ Level (if applicable)
##   ⊢ Player.tscn
##   |      ⊢ Camera and UI 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_player() -> Player:
	return %Player
