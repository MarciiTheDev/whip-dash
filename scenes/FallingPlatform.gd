extends Node2D

export(NodePath) var targetPath
export var endPosition=10
var fall=false
var originalPosition:=Vector2.ZERO
export var fallingSpeed=1

func _ready():
	originalPosition=position
	var target = get_node_or_null(targetPath)
	if target :
		target.connect("body_entered", self, "_on_button_body_entered")

func _on_button_body_entered(body: Node) -> void:
	if body is KinematicBody2D:
		print("Pressed by player")
		fall=true
	
func _process(delta):
	if fall:
		if position.y != originalPosition.y+endPosition*50:
			position.y+=(endPosition*50/abs(endPosition*50))*fallingSpeed
