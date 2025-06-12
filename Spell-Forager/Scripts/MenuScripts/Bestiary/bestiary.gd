extends Control

@onready var bestiarySlot = preload("res://Scenes/MenuScenes/Bestiary/bestiary_slot.tscn")
@onready var leftPage = $MarginContainer/HBoxContainer/LeftPage
@onready var rightPage = $MarginContainer/HBoxContainer/RightPage

@export var regionName = null
@export var page = 0

signal slot_clicked(enemy: Array, id: int, region: String, bestiarySize: int)

var enemies = []
var leftSlots: Array = []
var rightSlots: Array = []
var data_loaded := false

func _ready() -> void:
	#Tworzenie slotów
	for i in range(6):
		var slotInstance = bestiarySlot.instantiate()
		slotInstance.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		slotInstance.slot_clicked.connect(_on_slot_clicked)
		slotInstance.slotId = i + (page * 12)
		leftPage.add_child(slotInstance)
		leftSlots.append(slotInstance)
		
	for i in range(6):
		var slotInstance = bestiarySlot.instantiate()
		slotInstance.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		slotInstance.slot_clicked.connect(_on_slot_clicked)
		slotInstance.slotId = i + 6 + (page * 12)
		rightPage.add_child(slotInstance)
		rightSlots.append(slotInstance)


func _process(delta: float) -> void:
	if regionName != null and not data_loaded:
		_fill_slots()
		data_loaded = true
	
	
func _fill_slots() -> void:
	# Zebranie wszystkich przeciwników z regionu w 1 liste
	var region = EntityData.OPPONENTS_BY_REGION[regionName][EntityData.DIFFICULTY.easy]
	for key in region:
		enemies.append([key, region[key]])

	# Wypełnienie slotów przeciwnikami
	for i in range(0 + (page * 12), 6 + (page * 12)):
		var container = leftSlots[i - (page * 12)].get_node("Panel/CenterContainer/TextureRect")
		if enemies.size() > i:
			var enemyInstance = load(enemies[i][1]['scene']).instantiate()
			container.texture = enemyInstance.get_node("Sprite2D").texture
			
	for i in range(6 + (page * 12), 12 + (page * 12)):
		var container = rightSlots[i - 6 - (page * 12)].get_node("Panel/CenterContainer/TextureRect")
		if enemies.size() > i:
			var enemyInstance = load(enemies[i][1]['scene']).instantiate()
			container.texture = enemyInstance.get_node("Sprite2D").texture

func _on_slot_clicked(id: int) -> void:
	var enemyWithTiers: Array
	for key in EntityData.FORREST_ENEMIES_BY_DIFFICULTY:
		var difficulty =  EntityData.FORREST_ENEMIES_BY_DIFFICULTY[key]
		if enemies.size() > id:
			if enemies[id][0] in difficulty:
				enemyWithTiers.append(difficulty[enemies[id][0]])
	if enemyWithTiers.size() > 0:
		slot_clicked.emit(enemyWithTiers, id, regionName, enemies.size())
