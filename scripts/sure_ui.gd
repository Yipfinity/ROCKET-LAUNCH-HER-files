extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$PTS.text = str(Global.points) + " POINTS"

func _on_yes_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/victory.tscn")


func _on_no_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/pickyourpoison.tscn")
