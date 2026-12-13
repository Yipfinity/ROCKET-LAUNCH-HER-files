extends CharacterBody3D

@export var health = 5 * Global.strength

@onready var blood = preload("res://scenes/wood.tscn")

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

func _physics_process(delta: float) -> void:
	var ocean = get_parent().find_child("Ocean")

	if health <= 0:
		Global.enemies_left -= 1
		add_bonus()
		
		var blood_instance = blood.instantiate()
		add_sibling(blood_instance)
		blood_instance.global_position = global_position
		blood_instance.emitting = true
		queue_free()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() / 25
	else:
		velocity.x /= 1 + 0.1
		velocity.z /= 1 + 0.1
	if position.y < ocean.position.y:
		velocity.y = 6
		health -= 100
		get_parent().find_child("Player").find_child("dmg").play()
	
	velocity.x /= 1 + 0.05
	velocity.z /= 1 + 0.05
	move_and_slide()

func add_bonus():
	var player = get_parent().find_child("Player")
	var ocean = get_parent().find_child("Ocean")

	if sqrt((player.velocity.x * player.velocity.x) + (player.velocity.z * player.velocity.z)) > 20 and position.distance_to(player.position) < 5:
		Bonuses.bonuses.append("DUNKED")
	elif position.y < ocean.position.y + 0.1:
		Bonuses.bonuses.append("DROWNED")
	elif not is_on_floor():
		Bonuses.bonuses.append("AIRKILL")
	elif position.distance_to(player.position) > 25:
		Bonuses.bonuses.append("SNIPED")
	else:
		Bonuses.bonuses.append("KILL")
