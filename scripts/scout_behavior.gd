extends CharacterBody3D

@export var health = 15 * Global.strength

@onready var blood = preload("res://scenes/blood.tscn")
@onready var jump = preload("res://sprites/husk_walk1.png")
@onready var fall = preload("res://sprites/husk_walk2.png")

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var horizontal_vel = 0
var vis_offset = 0
var vis_offset_vel = 0

func _physics_process(delta: float) -> void:
	var ocean = get_parent().find_child("Ocean")
	var floor = find_child("FloorRay")
	var wall = find_child("WallRay")
	var hop = find_child("HopRay")

	if is_on_floor() and wall.is_colliding() and not hop.is_colliding():
		velocity.y = 13
		horizontal_vel = 2
	if floor.is_colliding() and not wall.is_colliding():
		if is_on_floor():
			horizontal_vel = 4
	else:
		horizontal_vel /= 2
		rotation.y += PI / 16 * (delta * 60)
		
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
		
	velocity.x += sin(rotation.y) * horizontal_vel
	velocity.z += cos(rotation.y) * horizontal_vel
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() / 25
	else:
		velocity.x /= 2
		velocity.z /= 2
	if vis_offset_vel > 0:
		$Sprite3D.texture = jump
	else:
		$Sprite3D.texture = fall

	if position.y < ocean.position.y:
		velocity.y = 6
		health -= 100
		get_parent().find_child("Player").find_child("dmg").play()
	
	velocity.x /= 1 + 0.05
	velocity.z /= 1 + 0.05
	move_and_slide()
	vis_offset_vel += -5.0 / 25
	vis_offset += vis_offset_vel / 20.0
	$Sprite3D.position.y = vis_offset - 0.62
	$Marker.position.y = vis_offset + 0.17
	if vis_offset < 0:
		vis_offset = 0
		vis_offset_vel = 0
		if is_on_floor():
			vis_offset_vel = 3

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
