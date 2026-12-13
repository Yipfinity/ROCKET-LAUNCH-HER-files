extends StaticBody3D
var SPEED = 25.0/100
var SPEED_BEGIN = SPEED
var DECELERATION = 96.0/10000
const RADIUS = 4.0

@export var damage = 10
@export var damage_type = "explosion"
@export var damage_radius = 5

# explosions don't have collisionshapes because
# the rockets handle that
# 
# WITH MATH

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Explode.volume_linear = db_to_linear(-20) * (Global.sfx / 50.0)
	$Explode.playing = true
	find_child("MeshInstance3D").scale = Vector3(0, 0, 0)

# how the living fuck do i apply deltatime to this
func _process(delta: float) -> void:
	find_child("MeshInstance3D").scale += Vector3(SPEED, SPEED, SPEED)
	SPEED -= DECELERATION
	DECELERATION /= 1 + 0.04
	find_child("MeshInstance3D").transparency = 1 - (SPEED / SPEED_BEGIN)
	find_child("OmniLight3D").light_energy = (SPEED / SPEED_BEGIN) * 20
	if SPEED < 0.002:
		queue_free()
