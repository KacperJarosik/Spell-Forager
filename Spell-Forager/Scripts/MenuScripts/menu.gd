extends Control

@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit

@onready var forestButton = $HBoxContainer/MarginContainer/VBoxContainer/Forest
@onready var settingsButton = $HBoxContainer/MarginContainer/VBoxContainer/Settings
@onready var inventoryButton = $HBoxContainer/MarginContainer/VBoxContainer/Inventory
@onready var quitButton = $HBoxContainer/MarginContainer/VBoxContainer/Quit
@onready var book = $HBoxContainer/Book
@onready var animatedSprite = $HBoxContainer/AnimatedSprite2D
@onready var forestBestiaryInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary.tscn").instantiate()
@onready var bestiaryDeatailsInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary_details.tscn").instantiate()

var lastOpenPage = "SETTINGS"
var justOpened = false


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
		open_close_book()


func hide_book():
	self.visible = false
		

func open_close_book():
	if self.visible:
		_hide_everything()
		animatedSprite.play("close_book")
		animatedSprite.animation_finished.connect(hide_book, CONNECT_ONE_SHOT)
	else:
		justOpened = true
		self.visible = true
		animatedSprite.play("open_book")
		animatedSprite.animation_finished.connect(open_last_page, CONNECT_ONE_SHOT)
	
	
func open_last_page():
	if lastOpenPage == "FOREST":
		_on_forest_press()
	elif lastOpenPage == "SETTINGS":
		_on_settings_press()
	elif lastOpenPage == "INVENTORY":
		_on_inventory_press()
	justOpened = false
	
	
func set_visible_last_page():
	if lastOpenPage == "FOREST":
		forestBestiaryInstance.visible = true
	elif lastOpenPage == "SETTINGS":
		pass
	elif lastOpenPage == "INVENTORY":
		pass
	

func _hide_everything():
	forestBestiaryInstance.visible = false
	bestiaryDeatailsInstance.visible = false


func _on_forest_press():
	if lastOpenPage == "FOREST" and !justOpened:
		print(lastOpenPage, justOpened)
		pass
	_hide_everything()
	lastOpenPage = "FOREST"
	if !justOpened:
		animatedSprite.play("flip_left")
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()


func _on_settings_press():
	if lastOpenPage == "SETTINGS" and !justOpened:
		pass
	_hide_everything()
	lastOpenPage = "SETTINGS"
	if !justOpened:
		animatedSprite.play("flip_left")
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()


func _on_inventory_press():
	if lastOpenPage == "INVENTORY" and !justOpened:
		pass
	_hide_everything()
	lastOpenPage = "INVENTORY"
	if !justOpened:
		animatedSprite.play("flip_left")
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()
	
	
func _on_quit_press():
	get_tree().quit()


func _on_bestiary_details_pressed(enemy: Array, id: int, region):
	_hide_everything()
	if region == EntityData.REGION.forrest:
		region == "FORREST"
	bestiaryDeatailsInstance.enemyId = id
	bestiaryDeatailsInstance.tiers = enemy
	bestiaryDeatailsInstance.region = region
	bestiaryDeatailsInstance.visible = true


func _on_enemy_change(id: int, region):
	if region == EntityData.REGION.forrest:
		forestBestiaryInstance._on_slot_clicked(id)
