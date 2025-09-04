extends Node2D

@onready var ui = $UI
@onready var play_button = ui.get_node("PlayButton")
@onready var controls_button = ui.get_node("ControlsButton")

@onready var introduction_instance = preload("res://Scenes/Introduction/introduction.tscn").instantiate()

func _on_play_pressed() -> void:
    add_child(introduction_instance)
    ui.visible = false
    pass

func _on_game_controls_pressed() -> void:
    play_button.disabled = true
    controls_button.disabled = true

    var controls_instance = preload("res://Scenes/Controls/controls.tscn").instantiate()
    ui.add_child(controls_instance)
    pass
