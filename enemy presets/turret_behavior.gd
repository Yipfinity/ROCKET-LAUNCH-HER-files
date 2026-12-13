extends CharacterBody3D
const rocket_speed = -64

var reload = 0

@export var health = 16 * Global.strength

@onready var blood = preload("res://scenes/blood.tscn")
@onready var rocket = preload("res://scenes/enemy_rocket.tscn")
@onready var texture1 = preload("res://sprites/medusa-marksman1.png")
@onready var texture2 = preload("res://sprites/medusa-marksman2.png")
var prev_found_status = false
var	found_leniency = 0
const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:
	var ocean = get_parent().find_child("Ocean")
	var player = get_parent().find_child("Player")

	var rayman = find_child("WallChecker")
	rayman.look_at(player.position)
	
	reload -= delta * 50
	if rayman.get_collider() != null:
		if rayman.get_collider().name == "Player":
			find_child("Sprite3D").texture = texture2
			if prev_found_status == false:
				$Found.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
				$Found.play()
				find_child("OmniLight3D").light_energy = 1.0
				found_leniency = 60
			prev_found_status = true
		else:
			if found_leniency < 0:
				find_child("Sprite3D").texture = texture1
				find_child("OmniLight3D").light_energy = 0.0
				prev_found_status = false
			else:
				found_leniency -= delta * 30
	else:
		if found_leniency < 0:
			find_child("Sprite3D").texture = texture1
			find_child("OmniLight3D").light_energy = 0.0
			prev_found_status = false
		else:
			found_leniency -= delta * 30
		
	if reload < 0:
		if rayman.get_collider() != null:
			if rayman.get_collider().name == "Player":
				fire_rocket()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() / 25
	if health <= 0:
		Global.enemies_left -= 1
		add_bonus()
		
		if Global.portrait == 1:
			Global.portrait = 4
		elif Global.portrait == 4:
			Global.portrait = 5
		var blood_instance = blood.instantiate()
		add_sibling(blood_instance)
		blood_instance.global_position = global_position
		blood_instance.emitting = true
		queue_free()
	if position.y < ocean.position.y:
		velocity.y = 6
		health -= 100
		get_parent().find_child("Player").find_child("dmg").play()
	velocity.x /= 1.05
	velocity.z /= 1.05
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

func fire_rocket():
	$Fire.volume_linear = db_to_linear(-3) * (Global.sfx / 50.0)
	$Fire.play()
	var player = get_parent().find_child("Player")
	var destination = player.position + (Vector3(0, TAU / 6, 0))
	var difference = position - destination
	difference = difference.normalized()

	var rocket_instance = rocket.instantiate()
	get_parent().add_sibling(rocket_instance)
	rocket_instance.global_position = position + (difference * Vector3(-3, -3, -3))
	rocket_instance.vel = difference * Vector3(rocket_speed, rocket_speed, rocket_speed)
	rocket_instance.player = player
	print("ENEMY rocket fired at " + str(position) + " with velocity " + str(difference))
	reload = 80
