extends Control

@export var settings = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	if settings == false:
		Global.points = 0
		OtherStats.waves = 0
		OtherStats.kills = 0
		OtherStats.time = 0
		Global.time = 80
		Global.enemies = 3
		Global.gap_size  = 60
		Global.strength = 1
		Global.fucked = false
		Global.reload_time = 80
		Global.flow_speed = 180
		Global.portrait = 1
		Global.level = 0

		get_tree().change_scene_to_file("res://scenes/tutorial.tscn")


func _on_options_pressed() -> void:
	if settings == false:
		settings = true
		find_child("Settings").visible = true


func _on_quit_pressed() -> void:
	if settings == false:
		get_tree().quit()


func _on_skip_pressed() -> void:
	if settings == false:
		Global.points = 0
		OtherStats.waves = 0
		OtherStats.kills = 0
		OtherStats.time = 0
		Global.time = 80
		Global.enemies = 3
		Global.gap_size  = 60
		Global.strength = 1
		Global.fucked = false
		Global.reload_time = 80
		Global.flow_speed = 180
		Global.portrait = 1
		Global.level = 0

		get_tree().change_scene_to_file("res://scenes/transition_begin.tscn")
