# GamblersJam
Our submission of the MFG Gambler's Jam

## Contributing

If we have a player, the player will be a child of this node.
Everything will be here and this scene will look somewhat like this:

```
Main

  ⊢ Background

  ⊢ Level (if applicable)

  ⊢ Player.tscn

  |      ⊢ Camera and UI 
```

If we go with a game that requires upgrades to projectiles, then we should use ** dependency injection ** :

(this is some pseudocode)

```
class BulletModifier{
	function applyModifier(Bullet){
		return new_bullet_with_effect
	}
}
```

so whenever we need to apply effects we just use the BulletModifiers
