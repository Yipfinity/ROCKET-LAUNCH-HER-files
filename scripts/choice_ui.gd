extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Global.music_mode = "CALM"
	$PTS.text = str(Global.points) + " POINTS"
	
func _on_proceed_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/pickyourpoison.tscn")


func _on_stop_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/areyousure.tscn")
