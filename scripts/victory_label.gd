extends Control

var wait = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not wait == 999:
		wait += delta * 60
	if wait > 200:
		find_child("Label").standard_y -= ((200-wait)/50)
	if wait > 300:
		wait = 999
		$Final.find_child("Val1").text = str(OtherStats.kills)
		$Final.find_child("Val2").text = str(OtherStats.waves)
		$Final.find_child("Val3").text = str(floor(OtherStats.time*10.0)/10.0)
		$Final.find_child("Val4").text = str(Global.points)
		
		$Final.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
