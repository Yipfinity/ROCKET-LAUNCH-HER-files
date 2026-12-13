extends TextureRect

@onready var portrait1 = preload("res://sprites/jane_expression1.png")
@onready var portrait2 = preload("res://sprites/jane_expression2.png")
@onready var portrait3 = preload("res://sprites/jane_expression3.png")
@onready var portrait4 = preload("res://sprites/jane_expression4.png")
@onready var portrait5 = preload("res://sprites/jane_expression5.png")
@onready var portrait6 = preload("res://sprites/jane_expression6.png")

func _physics_process(delta: float) -> void:
	match Global.portrait:
		1:
			texture = portrait1
		2:
			texture = portrait2
		3:
			texture = portrait3
		4:
			texture = portrait4
		5:
			texture = portrait5
		6:
			texture = portrait6
