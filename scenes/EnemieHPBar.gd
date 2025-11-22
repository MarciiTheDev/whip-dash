extends Node2D

export var maxHealth=1
export var health=0

func _process(delta):
	$StaminaBar.rect_size.x = 18*health
