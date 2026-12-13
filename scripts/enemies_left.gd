extends Label

var standard_x = float(position.x)
var standard_y = float(position.y)
var wait = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = str(Global.enemies_left)
	if Global.enemies_left <= 0:
		Global.enemies += 1
		print(get_parent().get_parent().get_parent().get_parent().get_parent().name)
		if get_parent().get_parent().get_parent().get_parent().get_parent().name == "Tutorial":
			get_tree().change_scene_to_file("res://scenes/transition_begin.tscn")

		else:
			get_tree().change_scene_to_file("res://scenes/transition_end.tscn")
	wait -= 1
	if wait < 0:
		wait = randf_range(1, 3)
		position.x = standard_x + randf_range(-1, 1)
		position.y = standard_y + randf_range(-1, 1)
