extends KinematicBody2D

export(NodePath) var targetPath
export var radius := 150
export var speed := 100

var target: Node2D = null

func _ready():
	target = get_node_or_null(targetPath)

func _physics_process(delta):
	if not target:
		return
	
	# Check if target is inside radius
	if position.distance_to(target.position) <= radius:
		# Check line of sight using RayCast2D
		if has_line_of_sight(target.position):
			# Move toward target
			var direction = (target.position - position).normalized()
			move_and_slide(direction * speed)
		else:
			# No line of sight → stop
			move_and_slide(Vector2.ZERO)
	else:
		# Target out of radius → stop
		move_and_slide(Vector2.ZERO)


func has_line_of_sight(target_pos: Vector2) -> bool:
	# Cast a ray between enemy and target
	var space_state = get_world_2d().direct_space_state
	var result = space_state.intersect_ray(position, target_pos, [self])
	
	# If ray hits nothing, or it hits the target, we have line of sight
	if not result:
		return true
	if result.collider == target:
		return true
	return false
