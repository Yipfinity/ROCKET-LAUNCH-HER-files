extends WorldEnvironment


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.enemies_left = Global.enemies
	environment.adjustment_brightness = 0.8
	environment.adjustment_contrast = 8.0
	environment.adjustment_saturation = 2.0
