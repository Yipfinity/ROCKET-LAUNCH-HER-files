extends Node2D

var frames_till_transition_end = 120

func _ready():
	OtherStats.waves += 1
	AudioController.stop_ambience()
	$kill.volume_linear = db_to_linear(6) * (Global.sfx / 50.0)
	$kill.playing = true
func _process(delta: float) -> void:
	frames_till_transition_end -= delta * 90
	if frames_till_transition_end < 0:
		get_tree().change_scene_to_file("res://scenes/choice.tscn")
