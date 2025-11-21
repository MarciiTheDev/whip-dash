extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
export var speed = 400
var screen_size

# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		
	velocity.y += get_gravity() * delta;
	
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite.play()
	
	var newPosition = position + velocity * delta
	newPosition.x = clamp(newPosition.x, 30, screen_size.x-30)
	newPosition.y = clamp(newPosition.y, 30, screen_size.y-30)
	print(newPosition.y)
	position = newPosition
