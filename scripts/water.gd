extends Node3D

func _physics_process(delta: float) -> void:
	position.x -= 0.015
	if position.x < -5.12:
		position.x = 0
