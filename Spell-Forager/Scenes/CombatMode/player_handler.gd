extends Node2D

@onready var card_hand_ui: CardHandUI = $"../FlowHandler/UI/CardHandUI"
@onready var card_pile_data: CardPileData = CardPileData.new()
@onready var card_hand_data: CardHandData = CardHandData.new()

func _on_draw_card_button_pressed() -> void:
	if card_pile_data.is_empty():
		return
	
	var card_data : CardData = card_pile_data.remove_card()
	card_hand_data.add_card(card_data)
	card_hand_ui.add_card(card_data)

func _on_discard_card_button_pressed() -> void:
	pass

func _on_reset_hand_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_add_card_a_to_pile_button_pressed() -> void:
	var card_data = CardData.new()
	card_data.name = 'Vine'
	card_data.description = 'Move'
	card_data.cost = '0'
	card_data.image = null
	card_data.actions = [
		ActionData.EFFECTS[ActionData.EFFECT_NAME.lightning_bolt]
	]
	card_pile_data.add_card(card_data)
	card_pile_data.shuffle()
	
func _on_add_card_b_to_pile_button_pressed() -> void:
	var card_data = CardData.new()
	card_data.name = 'Mushroom'
	card_data.description = 'Atack'
	card_data.cost = '2'
	card_data.image = null
	card_data.actions = [
		ActionData.EFFECTS[ActionData.EFFECT_NAME.up]
	]
	card_pile_data.add_card(card_data)
	card_pile_data.shuffle()

func _on_card_hand_ui_card_data_played(card_data: CardData, card_ui: CardUI) -> void:
	card_hand_data.remove_card(card_data)
	card_hand_ui.remove_card(card_ui)
