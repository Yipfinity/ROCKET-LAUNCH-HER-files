extends Node3D
var wait = 3

#var island_gen = [true, false, true, false, true, true, false, true, false, true, true, false, true, false, true, true, false, true, false, true, true, false, true, false, true]
var island_gen = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
# this sucks.
#
# but i have no time
# to fix this because
# this is a game jam game ffs.
# also this is my first time
# actually trying to make a game
# in godot,
# cut me some slack.
@onready var island_spawn = preload("res://island presets/island_spawn.tscn")
@onready var island1 = preload("res://island presets/island_1.tscn")
@onready var island2 = preload("res://island presets/island_2.tscn")
@onready var island3 = preload("res://island presets/island_3.tscn")
@onready var island4 = preload("res://island presets/island_4.tscn")
@onready var island5 = preload("res://island presets/island_5.tscn")


func _physics_process(delta: float) -> void:
	wait -= 1
	if wait < 0:
		var player = get_parent().find_child("Player")
		island_gen.shuffle()
		var island_point = -1
		for x in 5:
			for z in 5:
				island_point += 1
				
				# island 12 is the middle island.
				# that is where the player spawns.
				if island_gen[island_point] or island_point == 12:
					var pick_island = int(ceil(randf_range(0, 5)))
					var island_instance = TYPE_NIL
					var x_offset = (randf() * 40) - 20
					var z_offset = (randf() * 40) - 20
					var x_spawn = x * Global.gap_size
					var z_spawn = z * Global.gap_size
					if not island_point == 12:
						match pick_island:
							1:
								island_instance = island1.instantiate()
							2:
								island_instance = island2.instantiate()
							3:
								island_instance = island3.instantiate()
							4:
								island_instance = island4.instantiate()
							5:
								island_instance = island5.instantiate()
					else:
						island_instance = island_spawn.instantiate()
						player.position = Vector3(x_spawn + x_offset, 20, z_spawn + z_offset)
					add_sibling(island_instance)
					# offset the height to prevent z-fighting
					island_instance.global_position = Vector3(x_spawn + x_offset, randf_range(-0.1, 0.1), z_spawn + z_offset)
					var rotation_offset = int(floor(randf_range(0, 4))) * PI / 2
					island_instance.global_rotation = Vector3(0, rotation_offset, 0)
		queue_free()
