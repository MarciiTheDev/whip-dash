extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var speed = 400
export var jump_power = 800
export var jump_duration = 0.5
var velocity = Vector2.ZERO
var screen_size
var jump_multiplier
var jump_duration_passed = 0
var jump_lock = false
var cursorPositionCurent=Vector2.ZERO
var cursorPositionOrigin = Vector2.ZERO
var controller_cursor = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):

	
	var newVelocity = Vector2.ZERO
	if Input.is_action_pressed("hold_jump") and not jump_lock:
		if cursorPositionOrigin == Vector2.ZERO:
			cursorPositionOrigin = cursorPositionCurent
		var pol
		if (cursorPositionOrigin.x - cursorPositionCurent.x + cursorPositionOrigin.y - cursorPositionCurent.y) > 0:
			pol = 1
		else:
			pol = -1
		jump_multiplier = pol * clamp(sqrt(pow(cursorPositionOrigin.x - cursorPositionCurent.x, 2) + pow(cursorPositionOrigin.y - get_viewport().get_mouse_position().y, 2)), -300, 300) / 300
	if Input.is_action_just_released("hold_jump") and not jump_lock:
		jump_lock = true
		getPosition()
	
	if jump_lock and jump_duration_passed < jump_duration:
		print((clamp(cursorPositionOrigin.x - cursorPositionCurent.x, -300, 300) / 300) * (1 - jump_duration_passed/jump_duration))
		newVelocity.x += (clamp(cursorPositionOrigin.x - cursorPositionCurent.x, -300, 300) / 300)
		newVelocity.y += (clamp(cursorPositionOrigin.y - cursorPositionCurent.y, -300, 300) / 300)
		newVelocity = newVelocity.normalized() * jump_power  * (1 - jump_duration_passed/jump_duration)
		print(newVelocity)
		jump_duration_passed += delta
	
	if jump_lock and jump_duration_passed >= jump_duration:
		jump_duration_passed = 0
		cursorPositionOrigin = Vector2.ZERO
		jump_lock = false
	
	if newVelocity.length() > 0:
		$AnimatedSprite.play()
	
	velocity = newVelocity
	
func getPosition():
	if GlobalValues.ControllerOrMouse:
		cursorPositionCurent = get_viewport().get_mouse_position()
	else:
		var axis_x = Input.get_joy_axis(0, JOY_AXIS_0)
		var axis_y = Input.get_joy_axis(0, JOY_AXIS_1)
		var speed = 300
		controller_cursor += Vector2(axis_x, axis_y) * speed
		
		cursorPositionCurent = controller_cursor
	
	
	
func _physics_process(delta):
	velocity.y += 8000 * delta
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
