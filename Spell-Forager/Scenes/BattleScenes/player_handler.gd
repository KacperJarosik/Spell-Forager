extends Node2D

@onready var hand: Hand = $"../UI/CardHandArea"

@onready var card_pile_data: CardPileData = CardPileData.new()

func _on_draw_card_button_pressed() -> void:
	if card_pile_data.is_empty():
		return

	var card_data = card_pile_data.draw_card()
	if card_data:
		hand.draw_card(card_data)

func _on_discard_card_button_pressed() -> void:
	hand.discard_card()

func _on_reset_hand_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_add_card_a_to_pile_button_pressed() -> void:
	var card = CardData.new()
	card.name = 'a'
	card_pile_data.add_card(card)
	
	card_pile_data.shuffle()
	
func _on_add_card_b_to_pile_button_pressed() -> void:
	var card = CardData.new()
	card.name = 'b'
	card_pile_data.add_card(card)
	
	card_pile_data.shuffle()
