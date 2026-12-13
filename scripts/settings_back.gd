extends Button

@export var desc = text

var standard_x = position.x
var standard_y = position.y
var wait = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	wait -= 1
	if wait < 0:
		wait = randf_range(1, 3)
		position.x = standard_x + randf_range(-1, 1)
		position.y = standard_y + randf_range(-1, 1)
	if is_hovered():
		text = "> " + desc + " <"

	else:
		text = desc


func _on_pressed() -> void:
	get_parent().get_parent().settings = false
	get_parent().visible = false
