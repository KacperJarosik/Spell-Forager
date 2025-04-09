extends Control

@export var bestiaryEntry: BestiaryEntry
@onready var label = $Panel/VBoxContainer/HBoxContainer/PanelContainer/MarginContainer/Label
@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit
@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var picture = $Panel/VBoxContainer/HBoxContainer2/VBoxContainer/Panel/TextureRect
@onready var life = $Panel/VBoxContainer/HBoxContainer2/VBoxContainer/VBoxContainer/life
@onready var region = $Panel/VBoxContainer/HBoxContainer2/VBoxContainer/VBoxContainer/region
@onready var attributes = $Panel/VBoxContainer/HBoxContainer2/VBoxContainer/VBoxContainer/attributes
@onready var description = $Panel/VBoxContainer/HBoxContainer2/description

func _ready() -> void:
	exitButton.pressed.connect(_on_exit_press)
	backButton.pressed.connect(_on_back_press)
	SignalBus.menu_close.connect(_on_back_press)
	if bestiaryEntry:
		label.text = bestiaryEntry.name
		picture.texture = bestiaryEntry.texture
		life.text = "%d" % bestiaryEntry.life
		region.text = bestiaryEntry.region
		for attribute in bestiaryEntry.attributes:
			attributes.text += attribute + ""
		description.text = bestiaryEntry.description
			

func _on_exit_press():
	SignalBus.menu_close.emit()
	self.visible = false
	
func _on_back_press():
	self.visible = false
