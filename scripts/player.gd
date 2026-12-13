extends CharacterBody3D

const SPEED = 0.8
const JUMP_VELOCITY = 4.5
const DECELERATION = 0.1
const TERMINAL_VELOCITY = -100
var sliding = false
var slide_visual = 0.0
var ocean_flow = 0.0
var spawn_overlay = 60
var breath = 100
var breathcooldown = 0
var sog_time = 0

var last_water_status

var horizontal_speed = 0.0

func _ready():
	AudioController.play_ambience()
	Global.music_mode = "INTENSE"

func _physics_process(delta: float) -> void:
	$dmg.volume_linear = db_to_linear(6) * (Global.sfx / 50.0)
	$kill.volume_linear = db_to_linear(6) * (Global.sfx / 50.0)
	$water_in.volume_linear = db_to_linear(0) * (Global.sfx / 50.0)
	$water_out.volume_linear = db_to_linear(0) * (Global.sfx / 50.0)
	var rain = find_child("Rain")
	var mesh = find_child("MeshInstance3D")
	var collision = find_child("CollisionShape3D")
	var cam = find_child("SpringArm3D")
	var overlay = cam.find_child("Camera3D").find_child("UI").find_child("Underwater")
	var spawn = cam.find_child("Camera3D").find_child("UI").find_child("Spawn")
	var ocean = get_parent().find_child("Ocean")
	var breath_overlay = cam.find_child("Camera3D").find_child("UI").find_child("PortraitFade")
	var breath_warning = cam.find_child("Camera3D").find_child("UI").find_child("Portrait").find_child("Warning")

	spawn_overlay -= 1
	spawn.color = Color(1, 1, 1, spawn_overlay / 50.0)
	rain.rotation.y = cam.rotation.y
	
	if is_on_floor():
		if Input.is_action_pressed("slide"):
			sliding = true
		if sliding == true:
			horizontal_speed /= 1 + (DECELERATION / 32)
		else:
			horizontal_speed /= 1 + DECELERATION
	else:
		if position.y > ocean.position.y - 0.05:
			if Global.portrait == 2:
				Global.portrait = 3
				sog_time = 120
			if not get_parent().name == "Victory":
				velocity += (get_gravity() / 25)
			else:
				velocity += (get_gravity() / 150)
			overlay.color = "ffffff00"
			AudioController.above()
			ocean_flow += (0 - ocean_flow) / 6 * (delta * 60)

		else:
			velocity += (get_gravity() / -8)
			velocity.y += (position.y - ocean.position.y) * -1 + 1
			overlay.color = "00007863"
			AudioController.under()
			breath -= (delta * 50)
			breathcooldown = 120
			if sliding == true:
				velocity.y = 12
				Global.portrait = 3
				sog_time = 200
			else:
				Global.portrait = 2
			ocean_flow += (1 - ocean_flow) / 8 * (delta * 60)
			horizontal_speed += (40-horizontal_speed) / 16 * (delta * 60)
	
	position.z -= ocean_flow * (delta * (Global.flow_speed / 3))
	sog_time -= 1 * (delta * 60)
	if breath < 0:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
	if position.z < -100:
		position.z = 400
		spawn_overlay = 60
	
	if not(position.y > ocean.position.y - 0.05) == last_water_status:
		if position.y > ocean.position.y - 0.05:
			$water_out.play()
			if velocity.y < 8:
				velocity.y = 8
		else:
			$water_in.play()
	if breath < 100:
		if breathcooldown > 0:
			breathcooldown -= delta * 60
		else:
			if not Global.fucked == true:
				breath += (delta * 60) * 0.2
	if get_parent().name == "Victory":
		find_child("Rain").find_child("Emitter1").emitting = false
		AudioController.stop_ambience()
		breath = 100
	else:
		if Global.fucked == true:
			breath -= (delta * 60) * 0.1
			find_child("Rain").find_child("Emitter1").amount = 2000
		else:
			find_child("Rain").find_child("Emitter1").amount = 512
			
	breath_overlay.scale.y = 1 - (breath / 100)
	last_water_status = position.y > ocean.position.y - 0.05
	if Global.fucked == false:
		if breath < 60:
			breath_warning.visible = true
		else:
			breath_warning.visible = false
	else:
		breath_warning.visible = true
		breath_warning.text = "HURRY UP"
	
	if sog_time < 0 and Global.portrait == 3:
		Global.portrait = 1
	if is_on_floor() and sliding == true:
		slide_visual += (1-slide_visual)/4*(delta * 60)
	else:
		slide_visual += (0-slide_visual)/4*(delta * 60)

	mesh.rotation.x = slide_visual * (PI / 2)
	mesh.rotation.y = cam.rotation.y
	mesh.position.y = (PI * -0.1) * slide_visual
	
	collision.scale.y = 0.8 * (1 - (slide_visual / 2))
	collision.position.y = (PI * -0.1) * slide_visual
	
	#collision.rotation.x = slide_visual * (PI / 2)
	#collision.rotation.y = cam.rotation.y
	#collision.position.y = (PI * -0.1) * slide_visual

	cam.position.y = (TAU * 0.1) + ((PI * -0.2) * slide_visual)

	if Input.is_action_pressed("slide") and not is_on_floor():
			if position.y > ocean.position.y - 0.05 and sliding == false:
				if velocity.y > 0:
					velocity.y /= 1 + 0.5
				velocity.y -= 6
				print("SLAM")
	if Input.is_action_just_released("slide"):
		sliding = false
	
	velocity.x = sin(cam.rotation.y) * (0 - (SPEED * horizontal_speed))
	velocity.z = cos(cam.rotation.y) * (0 - (SPEED * horizontal_speed))
	
	if velocity.y < TERMINAL_VELOCITY:
		velocity.y = TERMINAL_VELOCITY
	if get_parent().name == "Victory":
		if velocity.y < 0.0:
			velocity.y = 0
	move_and_slide()
