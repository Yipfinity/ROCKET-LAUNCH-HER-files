extends Control

@export var state = false

func _ready() -> void:
	match name:
		"Fullscreen":
			state = Global.fullscreen
		"ShowWeapon":
			state = Global.showweapon
	if state == false:
		find_child("Box").color = Color(0.0, 0.129411765, 0.490196078, 1.0)
	else:
		find_child("Box").color = Color(0.0, 0.250980392, 1.0, 1.0)
	
func _on_button_pressed() -> void:
	print("poo")
	if state == true:
		state = false
		find_child("Box").color = Color(0.0, 0.129411765, 0.490196078, 1.0)
	else:
		state = true
		find_child("Box").color = Color(0.0, 0.250980392, 1.0, 1.0)
	match name:
		"Fullscreen":
			if state == true:
				DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
			else:
				DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			Global.fullscreen = state
		"ShowWeapon":
			Global.showweapon = state
