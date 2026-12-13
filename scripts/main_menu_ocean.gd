extends Node3D
var height = 0
var flow = 0
var pos_x = position.x

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	height += 1
	height %= 720
	flow += 3
	flow %= 672
	position.y = -1 + (sin(height / (57.3248407645 * 2)) * 0.8)
	position.x = pos_x + (flow / 672.0 * -16)
