extends Area2D


export var Quit:=false
var scene = preload("res://scenes/LeveL.tscn")
func _ready():
	self.connect("body_entered",self,"_on_body_entered")

	

func _on_body_entered(body:Node):
	if body is KinematicBody2D:
		if Quit:
			get_tree().quit()
		else:
			get_tree().change_scene_to(scene)
