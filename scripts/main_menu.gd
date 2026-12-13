extends Node3D

func _physics_process(delta: float) -> void:
	$Ocean2.volume_linear = db_to_linear(5) * (Global.ambi / 50.0)
	$Rain.volume_linear = db_to_linear(-16) * (Global.ambi / 50.0)
