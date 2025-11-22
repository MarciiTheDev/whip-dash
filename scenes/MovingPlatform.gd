extends Node2D
export(NodePath) var targetPath
var moving=false
var movingRight=true

func _ready():
	pass # Replace with function body.

func _on_button_body_entered(body: Node) -> void:
	if body is KinematicBody2D:
		print("Pressed by player")
		moving=true
		
		
