extends Control

@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit
@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var forestButton = $Panel/VBoxContainer/forest

func _ready() -> void:
	exitButton.pressed.connect(_on_exit_press)
	backButton.pressed.connect(_on_back_press)
	forestButton.pressed.connect(_on_forest_press)
	SignalBus.menu_close.connect(_on_back_press)

func _on_exit_press():
	SignalBus.menu_close.emit()
	self.visible = false
	
func _on_back_press():
	self.visible = false
	
func _on_forest_press():
	SignalBus.forest_open.emit()
