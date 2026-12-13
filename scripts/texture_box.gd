extends TextureRect

var standard_x = float(position.x)
var standard_y = float(position.y)
var wait = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wait -= 1
	if wait < 0:
		wait = randf_range(1, 3)
		position.x = standard_x + randf_range(-1, 1)
		position.y = standard_y + randf_range(-1, 1)
