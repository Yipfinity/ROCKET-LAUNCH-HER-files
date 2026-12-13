extends Node3D
var wait = 7
var delay = 10
var succesful_spawns = 0
var failsafe = 0
var enemy_instance = TYPE_NIL

@onready var cutout = preload("res://enemy presets/cutout.tscn")
@onready var scout = preload("res://enemy presets/scout.tscn")
@onready var turret = preload("res://enemy presets/turret.tscn")


func _physics_process(delta: float) -> void:
	wait -= 1
	delay -= 1
	if wait < 0 and delay < 0:
		delay = 1
		var rand_x = randf_range(-50, 350)
		var rand_z = randf_range(-50, 350)
		position = Vector3(rand_x, 0, rand_z)


func _on_area_3d_body_entered(body: Node3D) -> void:
	var enemies_unlocked = int(ceil((Global.level + 0.01) / 2))
	if enemies_unlocked > 3:
		enemies_unlocked = 3
	var pick_enemy = int(ceil(randf_range(0, enemies_unlocked)))
	match pick_enemy:
		1:
			enemy_instance = cutout.instantiate()
		2:
			enemy_instance = scout.instantiate()
		3:
			enemy_instance = turret.instantiate()
	print(enemy_instance)
	print("INSTANCE")
	add_sibling(enemy_instance)
	enemy_instance.global_position = Vector3(position.x, randf_range(50, 100), position.z)
	succesful_spawns += 1
	print(succesful_spawns)
	if succesful_spawns >= Global.enemies:
		queue_free()
