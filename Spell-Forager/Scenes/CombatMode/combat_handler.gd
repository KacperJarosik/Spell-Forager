class_name CombatHandler
extends Node

@onready var entity_handler: EntityHandler = get_node("../FlowHandler/EntityHandler")
@onready var tile_handler: TileHandler = get_node("../FlowHandler/TileHandler")
@onready var flow_handler: FlowHandler = get_node("../FlowHandler")

func _on_start_battle_pressed() -> void:
	flow_handler.start_battle()
	
