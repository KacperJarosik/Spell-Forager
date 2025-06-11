extends Node

@onready var inventory = preload("res://Data/Inventory/inventory.tres")


func _ready() -> void:
	add_item("Essence of Death")
	add_item("Essence of Life")
	add_item("Void Essence")
	
	
func add_item(item: String):
	var resourceName = find_item_from_string(item)
	if resourceName != "":
		var resource = load(resourceName)
		var foundItem = false
		for inventoryItem in inventory.items:
			if inventoryItem.item == resource:
				inventoryItem.quantity += 1
				foundItem = true
				break
		if !foundItem:
			var inventoryItem := InventoryItem.new()
			inventoryItem.item = resource
			inventoryItem.quantity = 1
			inventory.items.append(inventoryItem)
		ResourceSaver.save(inventory, "res://Data/Inventory/inventory.tres")
	
	
func remove_item(item: String):
	var resourceName = find_item_from_string(item)
	if resourceName != "":
		var resource = load(resourceName)
		var iterator = 0
		for inventoryItem in inventory.items:
			if inventoryItem.item == resource:
				inventoryItem.quantity -= 1
				if inventoryItem.quantity == 0:
					inventory.items.remove_at(iterator)
				break
			iterator += 1
		ResourceSaver.save(inventory, "res://Data/Inventory/inventory.tres")
	
	
func find_item_from_string(item: String):
	for tier in CraftingData.ITEM_TIERS:
		var dict = CraftingData.ITEM_TIERS[tier]
		for key in dict:
			if key == "Others":
				for newKey in dict[key]:
					if newKey == item:
						return dict[key][newKey]
			else:
				if key == item:
					return dict[key]
	return ""


func get_items():
	var list = []
	for inventoryItem in inventory.items:
		var item = []
		item.append(inventoryItem.quantity)
		item.append(inventoryItem.item.texture)
		list.append(item)
	return list
		
		
func get_item(name: String):
	for inventoryItem in inventory.items:
		if inventoryItem.item.name == name:
			return inventoryItem
	return null
