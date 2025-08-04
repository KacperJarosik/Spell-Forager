extends Node2D

@onready var   flow_handler: FlowHandler = $FlowHandler

signal battle_ended()

func _ready() -> void:
	flow_handler.load_player()
	flow_handler.generate_room(RoomGlobals.region.forrest, RoomGlobals.difficulty.easy)

	flow_handler.load_card_pile(PredefinedCardPileData.CARD_PILES.none)

	flow_handler.play_music()
	
	flow_handler.start_battle()
	pass

func _process(delta: float) -> void:
	pass
