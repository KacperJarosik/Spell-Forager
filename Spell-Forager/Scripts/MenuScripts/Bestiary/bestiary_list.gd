extends Control

@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit
@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@export var bestiary: Bestiary
@onready var grid = $Panel/VBoxContainer/ScrollContainer/GridContainer

func _ready() -> void:
	exitButton.pressed.connect(_on_exit_press)
	backButton.pressed.connect(_on_back_press)
	SignalBus.menu_close.connect(_on_back_press)
	if bestiary:
		for bestiaryEntry in bestiary.bestiaryEntries:
			var bestiarySlot = preload("res://Scenes/MenuScenes/Bestiary/bestiary_slot.tscn").instantiate()
			bestiarySlot.bestiaryEntry = bestiaryEntry
			grid.add_child(bestiarySlot)
			bestiarySlot.slot_clicked.connect(_on_slot_clicked)

func _on_exit_press():
	SignalBus.menu_close.emit()
	self.visible = false
	
func _on_back_press():
	self.visible = false
	
func _on_slot_clicked(item: BestiaryEntry):
	get_parent()._open_details(item)
