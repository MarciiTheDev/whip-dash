extends Node2D

export(NodePath) var targetPath
var target:Node =null
export var radius:=50
export var speed:=10


func _ready():
	
	target = get_node_or_null(targetPath)
	

func _process(delta):
	
	if playerInRadius = position.direction_to(target.position)<=radius:
		pass 
	
	pass
