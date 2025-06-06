class_name CardHandUI
extends Container

signal card_data_played(card_data: CardData, card_ui: CardUI)

const CARD = preload("res://Scenes/CardUI/card_ui.tscn")

func add_card(card_data: CardData) -> void:
	if card_data == null:
		return

	var card_ui = CARD.instantiate()
	add_child(card_ui)
	
	card_ui._set_card(card_data)
	
	card_ui.card_data_played.connect(_on_card_played)
	
	_update_cards()

func remove_card(card_ui: CardUI) -> void:
	card_ui.queue_free()
	
	_update_cards()

func clear_hand() -> void:
	for child in get_children():
		child.free()
	
	_update_cards()

func _on_card_played(card_data: CardData, card_ui: CardUI) -> void:
	card_data_played.emit(card_data, card_ui)

# temporary
func _update_cards() -> void:
	var cards = get_children()
	if cards.is_empty():
		return

	var card_width = cards[0].get_rect().size.x
	var total_width = card_width * cards.size()
	var container_width = get_size().x

	var start_x = (container_width - total_width) / 2
	var spacing = card_width * 1.2

	for i in range(cards.size()):
		var card = cards[i]
		card.position.x = start_x + i * spacing
		card.position.y = 0
