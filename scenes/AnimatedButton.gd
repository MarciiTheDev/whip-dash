extends Node


onready var textureObject= $TextureRect
onready var animSpritesObject= $AnimatedSprite


func _ready():
	
	self.connect("mouse_entered",self,"mouse_entered")
	self.connect("mouse_exited",self,"mouse_exited")
	pass # Replace with function body.


func mouse_entered():
	animSpritesObject.play("Hover")
	
func mouse_exited():
	animSpritesObject.play("Normal")
