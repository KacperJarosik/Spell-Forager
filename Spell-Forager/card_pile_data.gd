class_name CardPileData
extends Resource

@export var cards: Array[CardData] = []

func is_empty() -> bool:
	return cards.is_empty()

func shuffle() -> void:
	cards.shuffle()

func add_card(card: CardData) -> void:
	cards.append(card)

func draw_card() -> CardData:
	var card = cards.pop_front()
	return card

func clear() -> void:
	cards.clear()
