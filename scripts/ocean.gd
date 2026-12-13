extends StaticBody3D
var height = 0
var flow = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	height += delta * 60
	if height > 360:
		height - 360
	if not get_parent().name == "Victory":
		flow += (delta * Global.flow_speed)
	else:
		flow += (delta * Global.flow_speed/5)
	if flow > 672:
		flow -= 672
	position.y = 1.28 + (sin(height / 57.3248407645) * 0.8)
	position.z = (flow / 672.0 * -128)
