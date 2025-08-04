extends Control

@onready var cards_button     = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Cards
@onready var bestiary_button  = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Bestiary
@onready var inventory_button = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Inventory

signal open_menu(page: String)

func _ready() -> void:
	cards_button.pressed.connect(_on_cards_pressed)
	bestiary_button.pressed.connect(_on_bestiary_pressed)
	inventory_button.pressed.connect(_on_inventory_pressed)

func _on_cards_pressed():
	open_menu.emit("CARDS")
	
	
func _on_bestiary_pressed():
	open_menu.emit("FOREST")
	
	
func _on_inventory_pressed():
	open_menu.emit("INVENTORY")
