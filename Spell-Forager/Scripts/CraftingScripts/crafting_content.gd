extends Control

@onready var leftPage = $MarginContainer/HBoxContainer/LeftPage
@onready var slot1 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard
@onready var slot2 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard2
@onready var slot3 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard3
@onready var slot4 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard4
@onready var slot5 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard5
@onready var slot6 = $MarginContainer/HBoxContainer/LeftPage/CraftingCard6
@onready var ingredient1 = $MarginContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot
@onready var ingredient2 = $MarginContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot2
@onready var ingredient3 = $MarginContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot3
@onready var cardsCrafting = preload("res://Data/Crafting/Cards/crafting_cards.tres")
var slots: Array[Node]
var ingredients: Array[Node]


func _ready() -> void:
	slots = [slot1, slot2, slot3, slot4, slot5, slot6]
	ingredients = [ingredient1, ingredient2, ingredient3]
	
	
func set_cards(page: int):
	var iterator = page * 6
	for slot in slots:
		slot.get_node("Panel/CenterContainer/Label").text = cardsCrafting.cards[iterator].name
		var button = slot.get_node("Button")
		var callable = Callable(self, "_on_slot_pressed").bind(iterator)
		button.disconnect("pressed", callable)
		button.connect("pressed", callable)
		iterator += 1
		if iterator >= cardsCrafting.cards.size():
			break


func _on_slot_pressed(index: int) -> void:
	print(index)
	set_crafting_details(index)


func set_crafting_details(index: int):
	var iterator = 0
	for ingredient in cardsCrafting.cards[index].ingredients:
		ingredients[iterator].get_node("Panel/CenterContainer/TextureRect").texture = ingredient.texture
		iterator += 1
