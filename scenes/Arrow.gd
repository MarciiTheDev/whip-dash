extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _draw():
	if GlobalValues.DashDrag != Vector2.ZERO:
		print(GlobalValues.DashDrag)
		draw_line(Vector2.ZERO, Vector2.ZERO + (-1) * GlobalValues.DashDrag * 100, Color.green, 10.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	update()
