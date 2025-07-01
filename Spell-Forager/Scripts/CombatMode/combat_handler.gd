class_name CombatHandler
extends Node

signal battle_success(entities: Array[Entity])

@onready var   flow_handler: FlowHandler   = get_node("../FlowHandler")

func _ready() -> void:
	flow_handler.connect("battle_success", Callable(self, "_on_battle_success"))
	
func _on_battle_success(entities: Array[Entity]) -> void:
	print("combat ended, reloading")
	get_tree().reload_current_scene()

func _on_reset_hand_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_load_card_pile_button_pressed() -> void:
	flow_handler.load_card_pile(PredefinedCardPileData.CARD_PILES.none)

func _on_load_player_button_pressed() -> void:
	flow_handler.load_player()
 
func _on_load_room_button_pressed() -> void:
	flow_handler.load_room(PredefinedRoomData.ROOMS.none)
	
func _on_start_battle_button_pressed() -> void:
	flow_handler.start_battle()
	
func _on_draw_card_button_pressed() -> void:
	var card_data : CardData = flow_handler.card_pile_data.remove_card()
	
	flow_handler.card_hand_data.add_card(card_data)
	
	flow_handler.container.add_card(card_data)

func _on_discard_card_button_pressed() -> void:
	pass
