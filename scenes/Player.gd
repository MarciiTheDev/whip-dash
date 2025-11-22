extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var speed = 400
export var jump_power = 300
export var jump_duration = 0.2
var velocity = Vector2.ZERO
var screen_size
var jump_multiplier
var jump_duration_passed = 0
var jump_lock = false
var mouse_origin = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var newVelocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		newVelocity.x += 1
	if Input.is_action_pressed("move_left"):
		newVelocity.x -= 1
	if Input.is_action_pressed("jump_ctrl") and not jump_lock:
		if mouse_origin == Vector2.ZERO:
			mouse_origin = get_viewport().get_mouse_position()
		var pol
		if (mouse_origin.x - get_viewport().get_mouse_position().x + mouse_origin.y - get_viewport().get_mouse_position().y) > 0:
			pol = 1
		else:
			pol = -1
		jump_multiplier = pol * clamp(sqrt(pow(mouse_origin.x - get_viewport().get_mouse_position().x, 2) + pow(mouse_origin.y - get_viewport().get_mouse_position().y, 2)), -300, 300) / 300
	if Input.is_action_just_released("jump_ctrl") and not jump_lock:
		jump_lock = true
	
	if jump_lock and jump_duration_passed < jump_duration:
		print(jump_power * jump_multiplier)
		newVelocity.y += jump_multiplier * jump_power
		print(newVelocity.y)
		jump_duration_passed += delta
	
	if jump_lock and jump_duration_passed >= jump_duration:
		jump_duration_passed = 0
		mouse_origin = Vector2.ZERO
		jump_lock = false
	
	if newVelocity.length() > 0:
		newVelocity = newVelocity.normalized() * speed
		$AnimatedSprite.play()
	
	velocity = newVelocity
	
	#var newPosition = position + velocity * delta
	#newPosition.x = clamp(newPosition.x, 30, screen_size.x-30)
	#newPosition.y = clamp(newPosition.y, 30, screen_size.y-30)
	
	#position = newPosition
	
func _physics_process(delta):
	velocity.y += 5000 * delta
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
