extends Control

var descs = ["SPEED IT UP.", "SEND IN MORE.", "LONGER RELOAD.", "QUICKEN THE FLOW.", "NO CHANGE."]
var opt1 = TYPE_NIL
var opt2 = TYPE_NIL

func _ready() -> void:
	var opt1 = int(floor(randf_range(0, 4.999)))
	var opt2 = int(floor(randf_range(0, 4.999)))
	while opt1 == opt2:
		opt2 = floor(randf_range(0, 4))
	find_child("Opt1").desc = str(descs[opt1])
	find_child("Opt2").desc = str(descs[opt2])
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_opt_1_pressed() -> void:
	do_thing(find_child("Opt1").desc)
	
func _on_opt_2_pressed() -> void:
	do_thing(find_child("Opt2").desc)
	
func do_thing(opt):
	match opt:
		"SPEED IT UP.":
			Global.time = int(floor(Global.time / 1.15))
			print("LESS TIME")
			Global.mult += 0.3
		"SEND IN MORE.":
			Global.enemies = int(ceil(Global.enemies + 2))
			print("MORE ENEMIES")
			Global.mult += 0.1
		"QUICKEN THE FLOW.":
			Global.flow_speed = int(ceil(Global.flow_speed + 60))
			print("STRONGER FLOW")
			Global.mult += 0.1
		"LONGER RELOAD.":
			Global.reload_time = int(ceil(Global.reload_time / 1.25))
			print("LONGER RELOAD")
			Global.mult += 0.15
		"NO CHANGE.":
			print("NOTHING")
	get_tree().change_scene_to_file("res://scenes/transition_begin.tscn")
