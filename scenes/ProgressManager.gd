extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var current_checkpoint = 0
export var playerRef:NodePath

# Called when the node enters the scene tree for the first time.
func _ready():
	var initPos = Vector2.ZERO
	initPos.x = 36
	initPos.y = 1020
	get_node(playerRef).set("position", initPos)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var x = get_node(playerRef).get("position").x
	print(x)
	if x > 1100 and current_checkpoint <= 0:
		current_checkpoint = 1
	if x > 1600 and current_checkpoint <= 1:
		current_checkpoint = 2
	if x > 2030 and current_checkpoint <= 2:
		current_checkpoint = 3
	if x > 3670 and current_checkpoint <= 3:
		current_checkpoint = 4
	if x > 3670 and current_checkpoint <= 4:
		current_checkpoint = 5
	if x > 5300 and current_checkpoint <= 5:
		current_checkpoint = 6
	if x > 6300 and current_checkpoint <= 6:
		current_checkpoint = 7
