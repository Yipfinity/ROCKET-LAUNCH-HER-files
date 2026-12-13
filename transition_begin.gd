extends Node2D

var frames_till_transition_end = 120

func _process(delta: float) -> void:
	AudioController.above()
	AudioController.stop_ambience()
	
	frames_till_transition_end -= delta * 90
	if frames_till_transition_end < 0:
		Global.level += 1
		Global.portrait = 1
		if AudioController.find_child("Music_INTENSE").playing == false:
			AudioController.play_music()
		get_tree().change_scene_to_file("res://scenes/map.tscn")
