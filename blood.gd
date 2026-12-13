extends GPUParticles3D

var time = 300
func _ready() -> void:
	$Blood.volume_linear = db_to_linear(-10) * (Global.sfx / 50.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if time == 300:
		var sfx = int(ceil(randf_range(0, 3)))
		$Blood.playing = true
		OtherStats.kills += 1
		get_parent().find_child("Player").find_child("kill").play()
	time -= 1
	if time < 0:
		queue_free()
