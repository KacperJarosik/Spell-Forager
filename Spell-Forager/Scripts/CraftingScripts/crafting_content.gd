extends Control

@onready var leftPage = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage
@onready var slot1 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard
@onready var slot2 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard2
@onready var slot3 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard3
@onready var slot4 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard4
@onready var slot5 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard5
@onready var slot6 = $MarginContainer/HBoxContainer/HBoxContainer/LeftPage/CraftingCard6
@onready var ingredient1 = $MarginContainer/HBoxContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot
@onready var ingredient2 = $MarginContainer/HBoxContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot2
@onready var ingredient3 = $MarginContainer/HBoxContainer/HBoxContainer/RightPage/HBoxContainer/CraftingIngredientSlot3
@onready var button = $MarginContainer/HBoxContainer/HBoxContainer/RightPage/MarginContainer/CraftingButton
@onready var nextPageButton = $MarginContainer/HBoxContainer/NextPage
@onready var previousPageButton = $MarginContainer/HBoxContainer/PreviousPage
@onready var cardsCrafting = preload("res://Data/Crafting/Cards/crafting_cards.tres")
var slots: Array[Node]
var ingredients: Array[Node]
var currentCard = 0
var validIngredients = []

signal page_changed(next: bool)


func _ready() -> void:
	button.button_held.connect(_on_crafting_accepted)
	nextPageButton.pressed.connect(_on_next_page)
	previousPageButton.pressed.connect(_on_previous_page)
	slots = [slot1, slot2, slot3, slot4, slot5, slot6]
	ingredients = [ingredient1, ingredient2, ingredient3]
	validIngredients = [[false, ""], [false, ""], [false, ""]]
	
	
func set_cards(page: int):
	var iterator = page * 6
	set_crafting_details(iterator)
	for slot in slots:
		if iterator >= cardsCrafting.cards.size():
			slot.get_node("Panel/CenterContainer/Label").text = ""
			continue
		slot.get_node("Panel/CenterContainer/Label").text = cardsCrafting.cards[iterator].name
		if cardsCrafting.cards[iterator].texture != null:
			slot.get_node("Panel/CenterContainer/TextureRect").texture = cardsCrafting.cards[iterator].texture
		else:
			slot.get_node("Panel/CenterContainer/TextureRect").texture = null
		var button = slot.get_node("Button")
		var callable = Callable(self, "_on_slot_pressed").bind(iterator)
		button.disconnect("pressed", callable)
		button.connect("pressed", callable)
		iterator += 1


func _on_slot_pressed(index: int) -> void:
	currentCard = index
	set_crafting_details(index)


func set_crafting_details(index: int):
	var iterator = 0
	for ingredient in cardsCrafting.cards[index].ingredients:
		ingredients[iterator].get_node("Panel/CenterContainer/TextureRect").texture = ingredient.texture
		var item = InventoryManager.get_item(ingredient.name)
		if item != null:
			ingredients[iterator].get_node("Panel/CenterContainer/Panel/Label").text = "x%d" % item.quantity
			ingredients[iterator].get_node("Panel/CenterContainer/TextureRect").modulate = Color(1.0, 1.0, 1.0, 1.0)
			validIngredients[iterator][0] = true
			validIngredients[iterator][1] = ingredient.name
		else:
			ingredients[iterator].get_node("Panel/CenterContainer/Panel/Label").text = ""
			ingredients[iterator].get_node("Panel/CenterContainer/TextureRect").modulate = Color(0.3, 0.3, 0.3, 1.0)
			validIngredients[iterator][0] = false
			validIngredients[iterator][1] = ingredient.name
		iterator += 1


func _on_crafting_accepted():
	for validIngredient in validIngredients:
		print(validIngredient)
		if !validIngredient[0]:
			return	
	print("Udany crafting")


func _on_next_page():
	page_changed.emit(true)
	
	
func _on_previous_page():
	page_changed.emit(false)
