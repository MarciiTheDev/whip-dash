extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var current_checkpoint = 0
export var playerRef:NodePath
export var backgroundRef0:NodePath
var normalBackgroundPos0:Vector2

export var backgroundRef1:NodePath
var normalBackgroundPos1:Vector2

export var backgroundRef2:NodePath
var normalBackgroundPos2:Vector2

export var backgroundRef3:NodePath
var normalBackgroundPos3:Vector2

# Called when the node enters the scene tree for the first time.
func _ready():
	var initPos = Vector2.ZERO
	initPos.x = 36
	initPos.y = 1020
	normalBackgroundPos0 = get_node(backgroundRef0).get("position")
	normalBackgroundPos1 = get_node(backgroundRef1).get("position")
	normalBackgroundPos2 = get_node(backgroundRef2).get("position")
	normalBackgroundPos3 = get_node(backgroundRef3).get("position")
	get_node(playerRef).set("position", initPos)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var x = get_node(playerRef).get("position").x
	
	var newPos0 = normalBackgroundPos0
	newPos0.x -= (x / 6300) * 100
	get_node(backgroundRef0).set("position", newPos0)
	
	var newPos1 = normalBackgroundPos1
	newPos1.x -= (x / 6300) * 250
	get_node(backgroundRef1).set("position", newPos1)
	
	var newPos2 = normalBackgroundPos2
	newPos2.x -= (x / 6300) * 500
	get_node(backgroundRef2).set("position", newPos2)
	
	var newPos3 = normalBackgroundPos3
	newPos3.x -= (x / 6300) * 1000
	get_node(backgroundRef3).set("position", newPos3)
	
	if x > 1100 and current_checkpoint <= 0:
		current_checkpoint = 1
	if x > 1600 and current_checkpoint <= 1:
		current_checkpoint = 2
	if x > 2030 and current_checkpoint <= 2:
		current_checkpoint = 3
	if x > 3670 and current_checkpoint <= 3:
		current_checkpoint = 4
	if x > 5300 and current_checkpoint <= 4:
		current_checkpoint = 5
	if x > 6300 and current_checkpoint <= 5:
		current_checkpoint = 6
	if x > 6500:
		GlobalValues.GameComplete = true
		GlobalValues.gameActive = false
	GlobalValues.Current_Checkpoint = current_checkpoint
