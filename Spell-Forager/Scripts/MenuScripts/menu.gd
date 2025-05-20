extends Control

@onready var backButton = $Panel/VBoxContainer/HBoxContainer/back
@onready var exitButton = $Panel/VBoxContainer/HBoxContainer/exit

@onready var forestButton = $HBoxContainer/MarginContainer/VBoxContainer/Forest
@onready var settingsButton = $HBoxContainer/MarginContainer/VBoxContainer/Settings
@onready var inventoryButton = $HBoxContainer/MarginContainer/VBoxContainer/Inventory
@onready var quitButton = $HBoxContainer/MarginContainer/VBoxContainer/Quit
@onready var book = $HBoxContainer/Book
@onready var animatedSprite = $HBoxContainer/AnimatedSprite2D
@onready var animatedSpriteTabs = $HBoxContainer/AnimatedSpriteTabs
@onready var forestBestiaryInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary.tscn").instantiate()
@onready var bestiaryDeatailsInstance = preload("res://Scenes/MenuScenes/Bestiary/bestiary_details.tscn").instantiate()

var lastOpenPage = "SETTINGS"
var justOpened = false
var animationRunning = false
var isClosing = false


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
	animatedSpriteTabs.visible = false


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		open_close_book()


func hide_book():
	self.visible = false
	animationRunning = false
		
		
func close_book():
	animationRunning = false
	animatedSpriteTabs.visible = false
	animatedSprite.play("close_book")
	animationRunning = true
	animatedSprite.animation_finished.connect(hide_book, CONNECT_ONE_SHOT)
		

func open_close_book():
	if self.visible:
		_hide_everything()
		isClosing = true
		animatedSpriteTabs.play("disappear_tabs")
		animationRunning = true
		animatedSpriteTabs.animation_finished.connect(close_book, CONNECT_ONE_SHOT)
	else:
		isClosing = false
		justOpened = true
		self.visible = true
		animatedSprite.play("open_book")
		animationRunning = true
		animatedSprite.animation_finished.connect(open_last_page, CONNECT_ONE_SHOT)
	
	
func open_last_page():
	animationRunning = false
	animatedSpriteTabs.visible = true
	animatedSpriteTabs.play("appear_tabs")
	animationRunning = true
	await animatedSpriteTabs.animation_finished
	animationRunning = false
	if lastOpenPage == "FOREST" or lastOpenPage == "FOREST_DETAILS":
		_on_forest_press()
	elif lastOpenPage == "SETTINGS":
		_on_settings_press()
	elif lastOpenPage == "INVENTORY":
		_on_inventory_press()
	justOpened = false
	
	
func set_visible_last_page():
	animationRunning = false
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
	if (lastOpenPage == "FOREST" and !justOpened) or animationRunning or isClosing:
		return
	_hide_everything()
	animatedSpriteTabs.play("selected_forest")
	lastOpenPage = "FOREST"
	if !justOpened:
		animatedSprite.play("flip_left")
		animationRunning = true
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()


func _on_settings_press():
	if (lastOpenPage == "SETTINGS" and !justOpened) or animationRunning or isClosing:
		return
	_hide_everything()
	animatedSpriteTabs.play("selected_settings")
	lastOpenPage = "SETTINGS"
	if !justOpened:
		animatedSprite.play("flip_left")
		animationRunning = true
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()


func _on_inventory_press():
	if (lastOpenPage == "INVENTORY" and !justOpened) or animationRunning or isClosing:
		return
	_hide_everything()
	animatedSpriteTabs.play("selected_inventory")
	lastOpenPage = "INVENTORY"
	if !justOpened:
		animatedSprite.play("flip_left")
		animationRunning = true
		animatedSprite.animation_finished.connect(set_visible_last_page, CONNECT_ONE_SHOT)
	else:
		set_visible_last_page()
	
	
func _on_quit_press():
	get_tree().quit()


func _on_bestiary_details_pressed(enemy: Array, id: int, region, size: int):
	_hide_everything()
	if region == EntityData.REGION.forrest:
		lastOpenPage = "FOREST_DETAILS"
	animatedSprite.play("flip_left")
	animationRunning = true
	await animatedSprite.animation_finished
	animationRunning = false
	bestiaryDeatailsInstance.enemyId = id
	bestiaryDeatailsInstance.tiers = enemy
	bestiaryDeatailsInstance.region = region
	bestiaryDeatailsInstance.bestiarySize = size
	bestiaryDeatailsInstance.visible = true


func _on_enemy_change(id: int, region):
	var currentEnemy = bestiaryDeatailsInstance.enemyId
	_hide_everything()
	if region == EntityData.REGION.forrest:
		forestBestiaryInstance._on_slot_clicked(id)
	
	bestiaryDeatailsInstance.visible = false
	if currentEnemy > id:
		animatedSprite.play("flip_right")
	else:
		animatedSprite.play("flip_left")
	await animatedSprite.animation_finished
	bestiaryDeatailsInstance.visible = true
