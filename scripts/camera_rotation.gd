extends SpringArm3D
const rocket_speed = -48

var reload = 0

@onready var rocket = preload("res://scenes/rocket.tscn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	get_parent().find_child("Fire").volume_linear = db_to_linear(-20.0) * (Global.sfx / 50.0)
	var rocket_overlay = find_child("Camera3D").find_child("AnimatedSprite3D")
	
	find_child("Camera3D").find_child("AnimatedSprite3D").visible = Global.showweapon
	
	rocket_overlay.position.y = -0.06 + (get_parent().velocity.y / -1600.0)
	if rocket_overlay.position.y < -0.12:
		rocket_overlay.position.y = -0.12
	if rocket_overlay.position.y > -0.05:
		rocket_overlay.position.y = -0.05
	var reload_rect = find_child("Camera3D").find_child("UI").find_child("Reload")
	reload_rect.scale.x = 1 - (reload / 40)
	if not reload < 0:
		reload -= delta * Global.reload_time
		reload_rect.color = Color(0.7, 0, 0, 1)
	if reload < 0:
		reload = 0
		reload_rect.color = Color(1, 0, 0, 1)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation.x -= event.relative.y * (Global.mouse_sensitivity / 40000.0)
		if get_parent().sliding == true:
			rotation.y -= 0
		else:
			rotation.y -= event.relative.x * (Global.mouse_sensitivity / 40000.0)
		if rotation.x > PI / 2:
			rotation.x = PI / 2
		if rotation.x < 0 - PI / 2:
			rotation.x = 0 - PI / 2
	
	if event is InputEventMouseButton:
		if Input.is_action_just_pressed("fire"):
			if reload <= 0:
				fire_rocket()

func fire_rocket():
	get_parent().find_child("Fire").play()
	var rocket_overlay = find_child("Camera3D").find_child("AnimatedSprite3D")
	var ray = find_child("RayCast3D")
	var player = get_parent()
	var destination = ray.get_collision_point()
	var difference = player.position + Vector3(0, (TAU * 0.05), 0) - destination
	difference = difference.normalized()

	var rocket_instance = rocket.instantiate()
	get_parent().add_sibling(rocket_instance)
	rocket_instance.global_position = get_parent().position + Vector3(0, (TAU * 0.05), 0)
	rocket_instance.vel = difference * Vector3(rocket_speed, rocket_speed, rocket_speed)
	print("rocket fired at " + str(get_parent().position) + " with velocity " + str(difference))
	reload = 40
	
	rocket_overlay.frame = 0
	rocket_overlay.animation = "VUREN MAAR"
	rocket_overlay.play()


func _on_animated_sprite_3d_animation_finished() -> void:
	var rocket_overlay = find_child("Camera3D").find_child("AnimatedSprite3D")
	rocket_overlay.pause()
	rocket_overlay.animation = "idle"
