extends Node2D

@export var enemy_scene : PackedScene
@export var player : Player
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
	if randf() > 0.9:
		var enemy = enemy_scene.instantiate()
		enemy.player = player
		add_child(enemy)

func get_player() -> Player:
	return %Player
