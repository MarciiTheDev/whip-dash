extends Node2D
export(NodePath) var targetPath
var moving=false
var movingRight=true

var originalPosition:=Vector2.ZERO
export var endPosition=1
export var movmentSpeed=5

func _ready():
	var target = get_node_or_null(targetPath)
	if target :
		target.connect("body_entered", self, "_on_button_body_entered")

func _on_button_body_entered(body: Node) -> void:
	if body is KinematicBody2D:
		print("Pressed by player")
		moving=true
		
		
func _process(delta):
	if moving: 
		if movingRight:
			if position.x != originalPosition.x+endPosition*50 && movingRight	:
				print("moving right")
				position.x+=(endPosition*50/abs(endPosition*50))*movmentSpeed
			else:
				movingRight=false
		else:
			print(position.x,originalPosition.x)
			if position.x != originalPosition.x && !movingRight	:
				print("moving left")
				position.x-=(endPosition*50/abs(endPosition*50))*movmentSpeed
			else:
				movingRight=true
