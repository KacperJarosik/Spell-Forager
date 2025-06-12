extends Node

@onready var CraftingCard = preload("res://Data/Crafting/crafting_card.gd")
@onready var CraftingItem = preload("res://Data/Crafting/crafting_item.gd")
@onready var craftingCards = preload("res://Data/Crafting/Cards/crafting_cards.tres")


func _ready() -> void:
	randomize()
	init_ingredients_equaly()
	while get_distribution(CraftingData.COMMON)["Leaves"] == 0:
		init_ingredients_equaly()
	for craftingCard in craftingCards.cards:
		print(craftingCard.name)
		for ingredient in craftingCard.ingredients:
			print("\t" + ingredient.name)
	print(get_distribution(CraftingData.COMMON))
	print(get_distribution(CraftingData.RARE))
	print(get_distribution(CraftingData.EPIC))
	print(get_distribution(CraftingData.LEGENDARY))

func init_ingredients_equaly():
	craftingCards.cards.clear()
	for card in CraftingData.RECIPES_CARDS:
		var craftingCard := CraftingCard.new()
		craftingCard.name = card
		var texturePath = CraftingData.CARDS_TEXTURE[card]
		if texturePath != "":
			craftingCard.texture = load(texturePath)
		for ingredient in CraftingData.RECIPES_CARDS[card]:
			craftingCard.ingredients.append(get_random_value(ingredient))
		craftingCards.cards.append(craftingCard)
		
	make_even_distribution()
	
	ResourceSaver.save(craftingCards, "res://Data/Crafting/Cards/crafting_cards.tres")


func get_random_value(dict: Dictionary):
	var keys = dict.keys()
	var randomKey = keys[randi() % keys.size()]
	if randomKey == "Others":
		var newDict = dict[randomKey]
		keys = newDict.keys()
		randomKey = keys[randi() % keys.size()]
		return load(newDict[randomKey])
	return load(dict[randomKey])


func get_distribution(dict: Dictionary):
	var distribution = {}
	for key in dict:
		if key == "Others":
			for newKey in dict[key]:
				distribution[newKey] = 0
			continue
		distribution[key] = 0
	for craftingCard in craftingCards.cards:
		for ingredient in craftingCard.ingredients:
			var newDict = {}
			if dict.has("Others"):
				newDict = dict["Others"]
			if ingredient.name in dict.keys() or ingredient.name in newDict.keys():
				distribution[ingredient.name] += 1
	return distribution


func get_min_max_in_dict(dict: Dictionary):
	var minKey = dict.keys()[0]
	var maxKey = dict.keys()[0]
	var min = dict[dict.keys()[0]]
	var max = dict[dict.keys()[0]]
	for key in dict:
		if dict[key] > max:
			maxKey = key
			max = dict[key]
		elif dict[key] < min:
			minKey = key
			min = dict[key]
	return [[minKey, min], [maxKey, max]]


func switch_ingredient(maxIngredient: String, dict: Dictionary):
	for craftingCard in craftingCards.cards:
		var iterator = 0
		for ingredient in craftingCard.ingredients:
			if ingredient.name == maxIngredient:
				var newIngredient = get_random_value(dict)
				while newIngredient.name == maxIngredient:
					newIngredient = get_random_value(dict)
				craftingCard.ingredients[iterator] = newIngredient
				return
			iterator += 1


func make_even_distribution():
	for tier in CraftingData.ITEM_TIERS:
		var tierDict = CraftingData.ITEM_TIERS[tier]
		var distribution = get_distribution(tierDict)
		var minMax = get_min_max_in_dict(distribution)
		while abs(minMax[0][1] - minMax[1][1]) > 1:
			switch_ingredient(minMax[1][0], tierDict)
			distribution = get_distribution(tierDict)
			minMax = get_min_max_in_dict(distribution)
