extends TextureRect

var progress = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress += delta * 100
	if progress > 512:
		progress -= 512
	position.x = progress - 1400
