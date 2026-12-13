extends Area3D

func _on_area_entered(area: Area3D) -> void:
	if area.name == "Hitbox":
		print("HIT!!!! I'M HIT!!!!!")
		get_parent().get_parent().find_child("Player").find_child("dmg").playing = false
		get_parent().get_parent().find_child("Player").find_child("dmg").playing = true
		match area.get_parent().damage_type:
			"explosion":
				var dist = get_parent().position.distance_to(area.get_parent().position)
				if dist < area.get_parent().damage_radius:
					var effect = 1-(dist / area.get_parent().damage_radius)
					get_parent().health -= (area.get_parent().damage) * effect
					if dist < 1.2:
						get_parent().health -= (area.get_parent().damage) * effect
						print("DIRECT HIT")
						
					get_parent().velocity.y = area.get_parent().damage * 4 * effect
					var xdif = get_parent().position.x -area.get_parent().position.x
					var zdif = get_parent().position.z -area.get_parent().position.z
					var dif = Vector2(xdif, zdif).normalized()
					get_parent().velocity.x = area.get_parent().damage * 4 * effect * dif.x
					get_parent().velocity.z = area.get_parent().damage * 4 * effect * dif.y

			"normal":
				get_parent().health -= area.get_parent().damage
