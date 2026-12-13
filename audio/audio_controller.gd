extends Node3D

var mus_db = 0.0
var ocean_db = 0.0
var rain_db = 0.0
var underwater_db = 0.0

func play_music():
	find_child("Music_INTENSE").playing = true
	find_child("Music_CALM").playing = true

func stop_music():
	find_child("Music_INTENSE").playing = false
	find_child("Music_CALM").playing = false

func play_ambience():
	$Ocean.playing = true
	$Rain.playing = true
	$Underwater.playing = true

func stop_ambience():
		$Ocean.playing = false
		$Rain.playing = false
		$Underwater.playing = false

func above():
	mus_db = 11.0
	ocean_db = -2.0
	rain_db = -16.0
	underwater_db = -80.0
	
func under():
	mus_db = 0.0
	ocean_db = -8.0
	rain_db = -64.0
	underwater_db = 0.0

func _physics_process(delta: float) -> void:
	if Global.music_mode == "INTENSE":
		$Music_INTENSE.volume_linear = db_to_linear(mus_db) * (Global.mus / 50.0)
		$Music_CALM.volume_linear = 0.0
	else:
		$Music_INTENSE.volume_linear = 0.0
		$Music_CALM.volume_linear = db_to_linear(mus_db) * (Global.mus / 50.0)

	$Ocean.volume_linear = db_to_linear(ocean_db) * (Global.ambi / 50.0)
	$Rain.volume_linear = db_to_linear(rain_db) * (Global.ambi / 50.0)
	$Underwater.volume_linear = db_to_linear(underwater_db) * (Global.ambi / 50.0)
