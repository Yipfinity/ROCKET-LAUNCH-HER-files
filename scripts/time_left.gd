extends Label

var seconds = Global.time
var max_frames = 120
var frames = 0
var text1 = TYPE_NIL
var text2 = TYPE_NIL

var standard_x = float(position.x)
var standard_y = float(position.y)
var wait = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if seconds <= 10:
		if Global.fucked == false:
			$Ticking.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
			if not $Ticking.playing == true:
				$Ticking.play()
			$Ticking.pitch_scale = (12 - seconds) / 6.0
	if seconds >= 0:
		Global.fucked = false
		frames -= delta * 120
		if frames < 0:
			frames = max_frames
			seconds -= 1
		var text1 = "poop"
		var mins = 0
		if seconds > 59:
			text1 = str(seconds-60)
			mins = 1
		else:
			text1 = str(seconds)
		# putting in 100 would make the text weirdly scale at certain
		# points, 99.99 fixes this
		var text2 = str(int(floor(frames/120.0*99.99)))
		if text1.length() == 1:
			text1 = "0" + str(text1)
		if text2.length() == 1:
			text2 = "0" + str(text2)
		text = str(mins) + ":" + str(text1) + "." + str(text2)
	else:
		text = "HURRY UP"
		$Bell.volume_linear = db_to_linear(0) * (Global.sfx / 50.0)
		if Global.fucked != true:
			$Bell.play()
			$Ticking.stop()
		Global.fucked = true

	wait -= 1
	if wait < 0:
		wait = randf_range(1, 3)
		position.x = standard_x + randf_range(-1, 1)
		position.y = standard_y + randf_range(-1, 1)
