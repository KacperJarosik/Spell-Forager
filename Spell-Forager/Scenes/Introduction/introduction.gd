extends Node2D

@onready var ui = $UI
@onready var continue_button = ui.get_node("ContinueButton")

@onready var backstory_labels = [
    ui.get_node("BackstoryLabel1"),
    ui.get_node("BackstoryLabel2"),
    ui.get_node("BackstoryLabel3"),
    ui.get_node("BackstoryLabel4"),
    ui.get_node("BackstoryLabel5")
]

var current_label := 0

func _ready():
    for i in range(backstory_labels.size()):
        backstory_labels[i].visible = (i == 0)
    continue_button.pressed.connect(_on_continue_pressed)

func _on_continue_pressed():
    backstory_labels[current_label].visible = false
    current_label += 1
    if current_label < backstory_labels.size():
        backstory_labels[current_label].visible = true
    else:
        get_tree().change_scene_to_file("res://Scenes/MainMapScenes/main_map.tscn")