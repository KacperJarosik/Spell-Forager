class_name CardHandData
extends Resource

@export var cards: Array[CardData] = []

func is_empty() -> bool:
	return cards.is_empty()

func shuffle() -> void:
	cards.shuffle()

func add_card(card: CardData) -> void:
	cards.append(card)

func remove_card(card_to_remove: CardData) -> void:
	cards.erase(card_to_remove)

func size() -> int:
	return cards.size()
