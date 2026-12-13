extends Control

@export var value = 0.5
@export var pressed = false
func _ready() -> void:
	match name:
		"MusicSlider":
			value = Global.mus/100.0
		"AmbiSlider":
			value = Global.ambi/100.0
		"SfxSlider":
			value = Global.sfx/100.0
		"FovSlider":
			value = Global.fov/160.0
		"SensSlider":
			value = Global.mouse_sensitivity/200.0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if pressed == true:
		value = get_local_mouse_position().x / 300.0
		if value < 0:
			value = 0
		if value > 1:
			value = 1
	find_child("Button").position.x = value * 300 - 40
	find_child("Slider").scale.x = value
	if name == "FovSlider":
		find_child("Label").text = str(int(value*160))
	elif name == "SensSlider":
		find_child("Label").text = str(int(value*200))
	else:
		find_child("Label").text = str(int(value*100))
	match name:
		"MusicSlider":
			Global.mus = int(value*100)
		"AmbiSlider":
			Global.ambi = int(value*100)
		"SfxSlider":
			Global.sfx = int(value*100)
		"FovSlider":
			Global.fov = int(value*160)
		"SensSlider":
			Global.mouse_sensitivity = int(value*200)


func _on_button_button_down() -> void:
	pressed = true


func _on_button_button_up() -> void:
	pressed = false
