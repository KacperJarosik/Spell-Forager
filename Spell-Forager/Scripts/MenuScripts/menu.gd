extends Control

@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit

@onready var forestButton = $HBoxContainer/MarginContainer/VBoxContainer/Forest
@onready var settingsButton = $HBoxContainer/MarginContainer/VBoxContainer/Settings
@onready var inventoryButton = $HBoxContainer/MarginContainer/VBoxContainer/Inventory
@onready var quitButton = $HBoxContainer/MarginContainer/VBoxContainer/Quit
@onready var book = $HBoxContainer/Book
@onready var forestBestiaryInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary.tscn").instantiate()
@onready var bestiaryDeatailsInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary_details.tscn").instantiate()

func _ready() -> void:
	forestBestiaryInstance.regionName = EntityData.REGION.forrest
	forestBestiaryInstance.slot_clicked.connect(_on_bestiary_details_pressed)
	bestiaryDeatailsInstance.change_enemy.connect(_on_enemy_change)
	book.add_child(forestBestiaryInstance)
	book.add_child(bestiaryDeatailsInstance)
	_hide_everything()
	forestButton.pressed.connect(_on_forest_press)
	settingsButton.pressed.connect(_on_settings_press)
	inventoryButton.pressed.connect(_on_inventory_press)
	quitButton.pressed.connect(_on_quit_press)


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		switch_visible()


func switch_visible():
	if self.visible:
		self.visible = false
	else:
		self.visible = true


func _hide_everything():
	forestBestiaryInstance.visible = false
	bestiaryDeatailsInstance.visible = false


func _on_forest_press():
	_hide_everything()
	forestBestiaryInstance.visible = true


func _on_settings_press():
	_hide_everything()


func _on_inventory_press():
	_hide_everything()
	
	
func _on_quit_press():
	get_tree().quit()


func _on_bestiary_details_pressed(enemy: Array, id: int, region):
	_hide_everything()
	bestiaryDeatailsInstance.enemyId = id
	bestiaryDeatailsInstance.tiers = enemy
	bestiaryDeatailsInstance.region = region
	bestiaryDeatailsInstance.visible = true


func _on_enemy_change(id: int, region):
	if region == EntityData.REGION.forrest:
		forestBestiaryInstance._on_slot_clicked(id)
