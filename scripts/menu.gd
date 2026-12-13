extends Node3D

func _process(delta: float) -> void:
	OtherStats.time += delta
	if Input.is_action_just_pressed("menu"):
		if get_tree().paused == true:
			get_tree().paused = false
			$Paused.visible = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			
		else:
			get_tree().paused = true
			$Paused.visible = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			$Paused.settings = false
