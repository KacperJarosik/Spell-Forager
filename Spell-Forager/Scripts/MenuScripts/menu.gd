extends Control

@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit

@onready var forestButton = $HBoxContainer/MarginContainer/VBoxContainer/Forest
@onready var bestiaryScene = $BestiaryRegions

func _ready() -> void:
	forestButton.pressed.connect(_on_bestiary_press)
	SignalBus.menu_close.connect(_menu_close)
	SignalBus.forest_open.connect(_on_forest_open)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if self.visible:
			SignalBus.menu_close.emit()
		else:
			self.visible = true

func _on_bestiary_press():
	bestiaryScene.visible = true
	
func _menu_close():
	self.visible = false
	
func _on_forest_open():
	var bestiaryList = preload("res://Scenes/MenuScenes/Bestiary/bestiary_list.tscn").instantiate()
	add_child(bestiaryList)
	
func _open_details(item):
	var bestiaryEntryDetails = preload("res://Scenes/MenuScenes/Bestiary/bestiary_details.tscn").instantiate()
	bestiaryEntryDetails.bestiaryEntry = item
	add_child(bestiaryEntryDetails)
