extends CanvasLayer


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var lastTime = null
var lastDeathCount = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	lastDeathCount = GlobalValues.deathCounter
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$StaminaBar/StaminaBar.rect_size.x = GlobalValues.Stammina * 490
	if GlobalValues.gameActive and lastTime == null:
		lastTime = Time.get_ticks_msec()
	
	if not GlobalValues.gameActive:
		lastTime = null
	
	if lastTime != null:
		var timeDiff = Time.get_ticks_msec() - lastTime
		var minutes = floor(timeDiff / 60000)
		timeDiff -= 60000 * minutes
		var seconds = floor(timeDiff / 1000)
		timeDiff -= 1000 * seconds
		
		var string = ""
		if minutes > 0:
			if minutes >= 10:
				string += str(minutes) + ":"
			else:
				string += "0" + str(minutes) + ":"
		else:
			string += "00:"
		if seconds >= 10:
			string += str(seconds) + "."
		else:
			string += "0" + str(seconds) + "."
			
		if timeDiff >= 100:
			string += str(timeDiff)
		else:
			if timeDiff >= 10:
				string += "0" + str(timeDiff)
			else:
				string += "00" + str(timeDiff)
				
		$Timer/Timer.text = string
		
	if lastDeathCount != GlobalValues.deathCounter:
		lastDeathCount = GlobalValues.deathCounter
		$DeathC/DeathC.text = "Deaths: " + str(lastDeathCount)
		var tween = get_tree().create_tween()
		tween.tween_property($DeathC/DeathC.get("custom_fonts/font"), "size", 62, 0.1)
		tween.tween_property($DeathC/DeathC.get("custom_fonts/font"), "font_color", Color.red, 0.1)
		tween.tween_property($DeathC/DeathC.get("custom_fonts/font"), "size", 42, 0.1)
		tween.tween_property($DeathC/DeathC.get("custom_fonts/font"), "font_color", Color.white, 0.1)
