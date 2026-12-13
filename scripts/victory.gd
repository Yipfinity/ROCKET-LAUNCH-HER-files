extends Node3D

func _ready() -> void:
	$Piano1.volume_linear = db_to_linear(0) * (Global.sfx / 50.0)
	$Piano2.volume_linear = db_to_linear(-3) * (Global.sfx / 50.0)
	AudioController.stop_music()
	AudioController.stop_ambience()
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Time_left").seconds = 99999
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Time_left").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Enemies_left").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Crosshair").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Reload").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("ReloadBG").visible = false
	find_child("Player").find_child("SpringArm3D").reload = 999
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("Portrait").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("PortraitBG1").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("UI").find_child("PortraitBG2").visible = false
	find_child("Player").find_child("SpringArm3D").find_child("Camera3D").find_child("AnimatedSprite3D").rotation.y = PI
	Global.enemies_left = 2
	$Player.velocity.y = 64
