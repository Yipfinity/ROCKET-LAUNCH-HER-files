extends Node3D

func _ready() -> void:
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Time_left").seconds = 99999
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Time_left").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Enemies_left").visible = false
	Global.enemies_left = 2
	
func _process(delta: float) -> void:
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
