extends Node2D

var play_button
var controls_button

func _ready():
	var main_menu = get_tree().get_root().get_node("MainMenu")
	
	play_button = main_menu.get_node("UI/PlayButton")
	controls_button = main_menu.get_node("UI/ControlsButton")
	pass

func _input(event):
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		play_button.disabled = false
		controls_button.disabled = false
		
		queue_free()
	pass
