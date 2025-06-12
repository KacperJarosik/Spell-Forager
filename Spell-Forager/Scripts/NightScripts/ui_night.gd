extends Control

@onready var quitButton = $Quit
@onready var endFightButton = $EndFight
@onready var cardsButton = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Cards
@onready var bestiaryButton = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Bestiary
@onready var inventoryButton = $HBoxContainer/Panel/MarginContainer/HBoxContainer/MarginContainer2/HBoxContainer/Inventory
signal quit_pressed()
signal end_fight_pressed()
signal open_menu(page: String)


func _ready() -> void:
	quitButton.pressed.connect(_on_quit_pressed)
	endFightButton.pressed.connect(_on_end_fight_pressed)
	cardsButton.pressed.connect(_on_cards_pressed)
	bestiaryButton.pressed.connect(_on_bestiary_pressed)
	inventoryButton.pressed.connect(_on_inventory_pressed)


func _on_quit_pressed():
	quit_pressed.emit()
	
	
func _on_end_fight_pressed():
	end_fight_pressed.emit()	


func _on_cards_pressed():
	open_menu.emit("CARDS")
	
	
func _on_bestiary_pressed():
	open_menu.emit("FOREST")
	
	
func _on_inventory_pressed():
	open_menu.emit("INVENTORY")
