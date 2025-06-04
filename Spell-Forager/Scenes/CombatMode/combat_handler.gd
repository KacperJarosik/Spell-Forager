class_name CombatHandler
extends Node

@onready var entity_handler: EntityHandler = get_node("../FlowHandler/EntityHandler")
@onready var tile_handler: TileHandler = get_node("../FlowHandler/TileHandler")
@onready var flow_handler: FlowHandler = get_node("../FlowHandler")

func _on_add_player_button_pressed() -> void:
	var entity = preload("res://Scenes/Entity/Player/player.tscn").instantiate()
	var side = EntityData.SIDE.player 
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles([
		[1,1,1],
		[1,1,1],
		[1,1,1]], side)
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, side, entity)
		
func _on_add_rock_button_pressed() -> void:
	var entity = preload("res://Scenes/Entity/Feature/rock.tscn").instantiate()
	var side = EntityData.SIDE.opponent 
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles([
		[0,1,1],
		[0,1,1],
		[0,1,1]], side)
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, side, entity)

func _on_add_slime_button_pressed() -> void:
	var entity = preload("res://Scenes/Entity/Opponent/green_slime.tscn").instantiate()
	var side = EntityData.SIDE.opponent 
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles([
		[1,1,0],
		[1,1,0],
		[1,1,0]], side)
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, side, entity)

func _on_load_room_pressed() -> void:
	flow_handler.load_room(RoomData.ROOMS.none)

func _on_show_pattern_pressed() -> void:
	var side = EntityData.SIDE.opponent 
	tile_handler.display_movement_pattern(Vector2i(0, 1), side, ActionData.MOVEMENT_PATTERNS[5])


func _on_show_efect_pattern_pressed() -> void:
	var side = EntityData.SIDE.opponent 
	tile_handler.display_area_pattern(Vector2i(0, 1), side, ActionData.AREA_PATTERNS[12])
