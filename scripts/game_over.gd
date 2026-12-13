extends Node3D
var death = 80
var deathwait = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
func _process(delta: float) -> void:
	if not deathwait == 99:
		deathwait += delta
	$dead.volume_linear = db_to_linear(0) * (Global.sfx / 50.0)
	AudioController.stop_ambience()
	AudioController.stop_music()

	print(death)
	death /= 1 + delta*60
	$Control.find_child("Flash").offset_transform_scale.y = death/80.0

	if deathwait > 2 and not deathwait == 99:
		deathwait = 99
		var randomquote = int(ceil(randf_range(0, 4)))
		match randomquote:
			1:
				$Deathscreen.find_child("Quote").text = "you fought through layers of jealousy,\nyet you never thought to stop."
			2:
				$Deathscreen.find_child("Quote").text = "no need to rush into the ocean,\ntake some time to think during intermissions."
			3:
				$Deathscreen.find_child("Quote").text = "sometimes, your mistakes aren't avoidable,\nyou should've minimize them instead."
			4:
				$Deathscreen.find_child("Quote").text = "you pushed yourself to your limit,\nyet you failed to notice."
		$Deathscreen.visible = true
