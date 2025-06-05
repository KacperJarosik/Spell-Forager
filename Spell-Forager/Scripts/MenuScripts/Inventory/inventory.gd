extends Control

@onready var slot1 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot
@onready var slot2 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot2
@onready var slot3 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot3
@onready var slot4 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot4
@onready var slot5 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot5
@onready var slot6 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot6
@onready var slot7 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot7
@onready var slot8 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot8
@onready var slot9 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot9
@onready var slot10 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot10
@onready var slot11 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot11
@onready var slot12 = $MarginContainer/HBoxContainer/LeftPage/InventorySlot12

@onready var slot13 = $MarginContainer/HBoxContainer/RightPage/InventorySlot
@onready var slot14 = $MarginContainer/HBoxContainer/RightPage/InventorySlot2
@onready var slot15 = $MarginContainer/HBoxContainer/RightPage/InventorySlot3
@onready var slot16 = $MarginContainer/HBoxContainer/RightPage/InventorySlot4
@onready var slot17 = $MarginContainer/HBoxContainer/RightPage/InventorySlot5
@onready var slot18 = $MarginContainer/HBoxContainer/RightPage/InventorySlot6
@onready var slot19 = $MarginContainer/HBoxContainer/RightPage/InventorySlot7
@onready var slot20 = $MarginContainer/HBoxContainer/RightPage/InventorySlot8
@onready var slot21 = $MarginContainer/HBoxContainer/RightPage/InventorySlot9
@onready var slot22 = $MarginContainer/HBoxContainer/RightPage/InventorySlot10
@onready var slot23 = $MarginContainer/HBoxContainer/RightPage/InventorySlot11
@onready var slot24 = $MarginContainer/HBoxContainer/RightPage/InventorySlot12

var itemSlots = []


func _ready() -> void:
	itemSlots = [
		slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, 
		slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24
	]
	
	
func _process(delta: float) -> void:
	var inventoryItems = InventoryManager.get_items()
	var iterator = 0
	for item in inventoryItems:
		itemSlots[iterator].get_node("Panel/CenterContainer/ItemRect").texture = item[1]
		itemSlots[iterator].get_node("Panel/CenterContainer/Panel/Label").text = "x{count}".format({"count": item[0]})
		iterator += 1
