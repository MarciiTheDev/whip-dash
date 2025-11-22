extends Camera2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

export (NodePath) var target_path
export var speed = 10
var target

# Called when the node enters the scene tree for the first time.
func _ready():
	if target_path:
		target = get_node(target_path)


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
	
	
func _physics_process(delta):
	position = lerp(position, target.position, 10 * delta)
