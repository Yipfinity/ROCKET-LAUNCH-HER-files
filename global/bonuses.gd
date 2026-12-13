extends Node

@export var bonuses = []
@export var bonuses_age = []
@export var bonuses_gain = []

@export var rank = 1
@export var rank_meter = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if bonuses.size() > bonuses_age.size():
		for i in bonuses.size() - bonuses_age.size():
			
			var last_points = Global.points
			var p = 0
			if bonuses_age.size()+i > bonuses.size():
				return
			match bonuses[bonuses_age.size()+i]:
				"AIRKILL":
					rank_meter += 1.0
					p = 16
				"SNIPED":
					rank_meter += 1.0
					p = 16
				"DROWNED":
					rank_meter += 0.3
					p = 6
				"DUNKED":
					rank_meter += 1.0
					p = 16
				"KILL":
					rank_meter += 0.5
					p = 10
					
			if rank_meter >= 1:
				if rank < 6:
					rank_meter -= 1
					rank += 1
			if rank == 6 and rank_meter > 1:
				rank_meter = 1
			if rank > 0 and rank_meter > 0:
				rank_meter -= (4 + rank) * delta / 64
			if rank_meter < 0:
				if rank > 1:
					rank_meter += 1
					rank -= 1
			var mult = (1+((rank-1)/2.5)) + Global.mult
			Global.points += int(ceil(p * mult))
			bonuses_age.append(0.0)
			bonuses_gain.append(Global.points - last_points)
	
	if rank_meter >= 1:
		if rank < 6:
			rank_meter -= 1
			rank += 1
	if rank == 6 and rank_meter > 1:
		rank_meter = 1
	if rank > 0 and rank_meter > 0:
		rank_meter -= (4 + rank) * delta / 100
	if rank_meter < 0:
		if rank > 1:
			rank_meter += 1
			rank -= 1
	for i in bonuses_age.size():
		bonuses_age[i] += delta * 1
		if bonuses_age[i] > 6:
			bonuses_gain.remove_at(i)
			bonuses.remove_at(i)
			bonuses_age.remove_at(i)
			return
