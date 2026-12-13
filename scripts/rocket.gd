extends CharacterBody3D

@export var vel = Vector3(0, 0, 0)
@onready var explosion = preload("res://scenes/explosion.tscn")

const RADIUS = 5
const FORCE = 3.33
const LOSS = 0.16
var deathtimer = 9999

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Moving.volume_linear = db_to_linear(-8) * (Global.sfx / 50.0)
	velocity = vel
	deathtimer -= 1
	if deathtimer > 500:
		move_and_slide()
	if position.y < 0:
		print("OUUGGGHH I SANK -rocket")
		position.y += 9999
		find_child("GPUParticles3D").position.y -= 9999
		find_child("GPUParticles3D").emitting = false
		deathtimer = 500
	if deathtimer < 0:
		queue_free()

func _on_hurtbox_body_entered(body: Node3D) -> void:
	var explosion_instance = explosion.instantiate()
	add_sibling(explosion_instance)
	explosion_instance.global_position = global_position
	
	
	var player = get_parent().find_child("Player")
	var dif = player.position.distance_to(explosion_instance.global_position)
	
	if dif < RADIUS:
		if player.velocity.y < 0:
			player.velocity.y *= -1 + LOSS
		player.velocity.y += ((RADIUS - dif) / RADIUS) * FORCE * 6
		var horizontal_dif = Vector2(player.position.x, player.position.z).distance_to(Vector2(explosion_instance.global_position.x, explosion_instance.global_position.z))
		player.horizontal_speed += player.velocity.y
		player.horizontal_speed += (1-((RADIUS - horizontal_dif) / RADIUS)) * FORCE
		player.horizontal_speed *= 1 - LOSS
	position.y += 9999
	find_child("GPUParticles3D").position.y -= 9999
	find_child("GPUParticles3D").emitting = false
	deathtimer = 500
