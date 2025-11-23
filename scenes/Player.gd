extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var speed = 400
export var jump_power = 800
export var jump_duration = 0.5
export var stamina_cost = 20
export var checkpoints: NodePath
export var useStamina:=true
onready var animSprites= $AnimatedSprite
onready var collider = $CollisionShape2D
var velocity = Vector2.ZERO
var screen_size
var jump_multiplier
var jump_duration_passed = 0
var jump_lock = false
var cursorPositionCurent = Vector2.ZERO
var cursorPositionOrigin = Vector2.ZERO
var controller_cursor = Vector2.ZERO
var moveX=0
var moveY=0
var lastDeath
var IsOnFloor = true

var JumpSound = preload("res://sound/jump.mp3")
var FloorHitSound = preload("res://sound/ground.mp3")
var MusicStream = preload("res://sound/Music.mp3")

var gravitation=1

# Called when the node enters the scene tree for the first time.
func _ready():
	GlobalValues.deathCounter = 0
	lastDeath = OS.get_unix_time()
	screen_size = get_viewport_rect().size
	FloorHitSound.set_loop(false)
	$HitStream.stream = FloorHitSound
	JumpSound.set_loop(false)
	$JumpStream.stream = JumpSound
	$Music.stream = MusicStream
	$Music.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	var newVelocity = Vector2.ZERO
	if Input.is_action_pressed("hold_jump") and not jump_lock:
		cursorPositionOrigin = cursorPositionCurent
		gravitation = 1
		
		getPosition()
		var newDrag = Vector2.ZERO
		

		newDrag.x = clamp(cursorPositionOrigin.x - cursorPositionCurent.x, -300, 300) / 300
		newDrag.y = clamp(cursorPositionOrigin.y - cursorPositionCurent.y, -300, 300) / 300
		GlobalValues.DashDrag = newDrag
		if not is_on_floor():
			var degree= GlobalValues.DashDrag.angle() + deg2rad(90)
			collider.rotation=degree
			animSprites.rotation =degree
	if Input.is_action_just_released("hold_jump") and not jump_lock and GlobalValues.Stammina > 0:
		jump_lock = true
		$JumpStream.play()
		animSprites.play("jump")
		animSprites.frame=0
		
		if not GlobalValues.gameActive:
			GlobalValues.gameActive = true
		
		if useStamina:
			var jump_multiplier = clamp(sqrt(pow(cursorPositionOrigin.x - cursorPositionCurent.x, 2) + pow(cursorPositionOrigin.y - cursorPositionCurent.y, 2)), -300, 300) / 300
			GlobalValues.Stammina -= jump_multiplier * (stamina_cost / 100.0)
		
		
	if jump_lock and jump_duration_passed < jump_duration:
		
		moveX = clamp(cursorPositionOrigin.x - cursorPositionCurent.x, -300, 300) / 300
		moveY = clamp(cursorPositionOrigin.y - cursorPositionCurent.y, -300, 300) / 300
		
		newVelocity.x +=moveX
		newVelocity.y +=moveY
		newVelocity *= jump_power  * (1 - jump_duration_passed/jump_duration)
		jump_duration_passed += delta
	
	if jump_lock and jump_duration_passed >= jump_duration:
		jump_duration_passed = 0
		jump_lock = false

	if  is_on_floor():
		animSprites.rotation=0
		collider.rotation=0
		if not jump_lock:
			animSprites.play("idle")
	
	velocity = newVelocity
	
func getPosition():
	if GlobalValues.ControllerOrMouse:
		cursorPositionCurent = get_viewport().get_mouse_position()
	else:
		var axis_x = Input.get_joy_axis(0, JOY_AXIS_0)
		var axis_y = Input.get_joy_axis(0, JOY_AXIS_1)
		var speed = 300
		
		cursorPositionCurent += Vector2(axis_x * 300, axis_y * 300)
	
func _physics_process(delta):
	velocity.y += 8000 * delta * gravitation
	velocity.x += speed * moveX * delta

	velocity = move_and_slide(velocity, Vector2.UP)

	if is_on_floor():
		print("Ground")
		gravitation = 1.0
		if not IsOnFloor:
			IsOnFloor = true
			$HitStream.play()
		if GlobalValues.Stammina < 1:
			GlobalValues.Stammina += 0.005
	else:
		IsOnFloor = false
		gravitation += 0.05   # ramp gravity more gently
		print("Not on Ground")

	for i in range(get_slide_count()):
		var collision_info = get_slide_collision(i)
		collision(collision_info)	


func collision(collision_info: KinematicCollision2D):
	if collision_info.collider.get("name") == "Spikes":
		respawn()

func respawn():
	if OS.get_unix_time() - lastDeath >= 1:
		var checkpoint = GlobalValues.Current_Checkpoint
		position = get_node(checkpoints).get_child(checkpoint).get("position")
		GlobalValues.deathCounter += 1
		lastDeath = OS.get_unix_time()
