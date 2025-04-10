extends Control

@onready var bestiarySlot = preload("res://Scenes/MenuScenes/Bestiary/bestiary_slot.tscn")
@onready var leftPage = $HBoxContainer/LeftPage
@onready var rightPage = $HBoxContainer/RightPage

@export var page = 0

var leftSlots: Array = []
var rightSlots: Array = []

func _ready() -> void:
	#Tworzenie slotów
	for i in range(6):
		var slotInstance = bestiarySlot.instantiate()
		slotInstance.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		leftPage.add_child(slotInstance)
		leftSlots.append(slotInstance)
		
	for i in range(6):
		var slotInstance = bestiarySlot.instantiate()
		slotInstance.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		rightPage.add_child(slotInstance)
		rightSlots.append(slotInstance)
		
	#Zebranie wszystkich przeciwników z regionu w 1 liste
	var enemies = []
	for key_type in EntityData.FOREST_ENEMIES:
		var enemy_type = EntityData.FOREST_ENEMIES[key_type]
		for key in enemy_type:
			enemies.append(enemy_type[key])
	
	#Wypełnienie slotów przeciwnikami
	for i in range(0 + (page * 12), 6 + (page * 12)):
		var container = leftSlots[i - (page * 12)].get_node("Panel/CenterContainer/TextureRect")
		if enemies.size() > i:
			var enemyInstance = load(enemies[i]).instantiate()
			container.texture = enemyInstance.get_node("Sprite2D").texture
			
	for i in range(6 + (page * 12), 12 + (page * 12)):
		var container = rightSlots[i - 6 - (page * 12)].get_node("Panel/CenterContainer/TextureRect")
		if enemies.size() > i:
			var enemyInstance = load(enemies[i]).instantiate()
			container.texture = enemyInstance.get_node("Sprite2D").texture


func _process(delta: float) -> void:
	pass
