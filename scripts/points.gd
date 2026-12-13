extends Control

@onready var rank1 = preload("res://sprites/letters/rank_letter1.png")
@onready var rank2 = preload("res://sprites/letters/rank_letter2.png")
@onready var rank3 = preload("res://sprites/letters/rank_letter3.png")
@onready var rank4 = preload("res://sprites/letters/rank_letter4.png")
@onready var rank5 = preload("res://sprites/letters/rank_letter5.png")
@onready var rank6 = preload("res://sprites/letters/rank_letter6.png")

var bonus_list = []
var prev_rank = 6

func _ready() -> void:
	Bonuses.rank = 1
	Bonuses.rank_meter = 0.99
	Bonuses.bonuses = []
	$Label.text = ""
	$tung.volume_linear = db_to_linear(6) * (Global.sfx / 50.0)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if bonus_list.size() < Bonuses.bonuses.size():
		bonus_list.append(Bonuses.bonuses[bonus_list.size()])
	if bonus_list.size() > Bonuses.bonuses.size():
		bonus_list.remove_at(0)

	$Label.text = ""
	for i in bonus_list.size():
		$Label.text += "+" + str(Bonuses.bonuses_gain[i]) + " " + str(bonus_list[i]) + "\n"
	var meter = $StylemeterBG.find_child("Stylemeter")
	meter.scale.x = Bonuses.rank_meter
	
	var letter = $StylemeterBG.find_child("Letter")
	var textname = $StylemeterBG.find_child("Rankname")
	var pts = $StylemeterBG.find_child("PTS")
	var mult = $StylemeterBG.find_child("Mult")

	# deze code is kut
	# maar ik zal het niet oplossen :>
	pts.text = str(Global.points) + " POINTS"
	if prev_rank != Bonuses.rank:
		if Bonuses.rank > prev_rank:
			$tung.pitch_scale = 1 + ((Bonuses.rank*Bonuses.rank)/12)
			$tung.playing = true
			match Bonuses.rank:
				1:
					pass
				2:
					$Rank_awful.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
					$Rank_awful.play()
				3:
					$Rank_bad.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
					$Rank_bad.play()
				4:
					$Rank_cool.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
					$Rank_cool.play()
				5:
					$Rank_darn_cool.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
					$Rank_darn_cool.play()
				6:
					$Rank_fantastic.volume_linear = db_to_linear(2) * (Global.sfx / 50.0)
					$Rank_fantastic.play()
	prev_rank = Bonuses.rank
	match Bonuses.rank:
		1:
			letter.texture = rank1
			meter.color = Color(0.501960784, 0, 1)
			textname.text = "TUPID."
		2:
			letter.texture = rank2
			meter.color = Color(0, 0.125490196, 1)
			textname.text = "WFUL!"
		3:
			letter.texture = rank3
			meter.color = Color(0, 1, 1)
			textname.text = "AD!"
		4:
			letter.texture = rank4
			meter.color = Color(0, 1, 0.062745098)
			textname.text = "OOL!"
		5:
			letter.texture = rank5
			meter.color = Color(1, 0.811764706, 0)
			textname.text = "ARN' COOL!"
		6:
			letter.texture = rank6
			meter.color = Color(1, 0, 0)
			textname.text = "ANTASTIC!!"
	mult.text = " x" + str(Global.mult + round((1+((Bonuses.rank-1)/2.5))*100)/100)
