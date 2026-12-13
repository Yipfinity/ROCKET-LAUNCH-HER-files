extends Control

@export var settings = false


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	AudioController.stop_ambience()
	AudioController.stop_music()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_options_pressed() -> void:
	if settings == false:
		settings = true
		find_child("Settings").visible = true
