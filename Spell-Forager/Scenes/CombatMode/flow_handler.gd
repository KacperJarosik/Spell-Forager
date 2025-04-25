class_name FlowHandler
extends Node

signal player_card_played

@onready var tile_handler   : TileHandler   = get_node("TileHandler")
@onready var entity_handler : EntityHandler = get_node("EntityHandler")
@onready var card_hand_ui   : CardHandUI     = get_node("UI/CardHandUI")

var battle_status : bool = false

func _ready() -> void:
	if card_hand_ui:
		card_hand_ui.card_data_played.connect(_on_card_played)

func _on_card_played(card_data: CardData, card_ui: CardUI) -> void:
	player_card_played.emit(card_data, card_ui)

func load_player() -> void:
	var data = EntityData.ENTITIES["player"]
	
	var scene = load(data["scene"]).instantiate()
	
	scene.health = data["health"]
	scene.resistances = data["resistances"]
	
	var current_side = EntityData.SIDE.player
	var current_position = data["spawn"]
	
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, current_side)
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, current_side, scene)
		
	entity_handler.set_player(scene)

func load_room(room : Dictionary) -> void:
	var region = room["region"]
	var difficulty = room["difficulty"]
	
	var opponent_names : Array = room["opponents"]
	var features_dict  : Dictionary = room["features"]
	
	var opponents : Array[Opponent] = []
	for name_str in opponent_names:
		var name_enum = EntityData.OPPONENT_NAME[name_str]
		var data = EntityData.OPPONENTS_BY_REGION[region][difficulty].get(name_enum, null)
		if data:
			var scene = load(data["scene"]).instantiate()
			scene.health = data["health"]
			scene.resistances = data["resistances"]
			
			scene.actions = data["actions"]
									
			var current_side = EntityData.SIDE.opponent
			var current_position = data["spawn"]
				
			var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, current_side)
			if side_position != Vector2i(-1, -1):
				tile_handler.set_entity_on_tile(side_position, current_side, scene)
			opponents.append(scene)
	
	var features : Array[Feature] = []
	for side in features_dict.keys():
		var feature_names : Array = features_dict[side]
		for name_str in feature_names:
			var name_enum = EntityData.FEATURE_NAME[name_str]
			var data = EntityData.FEATURES_BY_REGION[region][difficulty].get(name_enum, null)
			if data:
				var scene = load(data["scene"]).instantiate()
				scene.health = data["health"]
				scene.resistances = data["resistances"]
				
				var current_side = side
				var current_position = data["spawn"]
				
				var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, current_side)
				if side_position != Vector2i(-1, -1):
					tile_handler.set_entity_on_tile(side_position, current_side, scene)
				
				features.append(scene)
	
	entity_handler.set_opponents(opponents)
	entity_handler.set_features(features)

func start_battle() -> void:
	load_player()
	load_room(RoomData.ROOMS.none)
	
	battle_loop()

func updata_battle_status() -> void:
	if entity_handler.is_player_defeated() or entity_handler.all_enemies_defeated():
		battle_status = false
	else:
		battle_status = true

func battle_loop() -> void:
	var i = 0
	
	battle_status = true
	while battle_status == true:
		declaree_opponent_turn()
		show_opponent_turn()
		
		await execute_player_turn()
		updata_battle_status()
		
		if battle_status == false:
			break
		
		execute_opponent_turn()
		updata_battle_status()
		
		i += 1
		if i > 10:
			break

func execute_player_turn() -> void:
	await player_card_played

func declaree_opponent_turn() -> void:
	var opponents = tile_handler.get_all_opponents_with_positions()
	for opponent in opponents:
		var position = opponent['position']
		var entity = opponent['entity']
		
		entity.declare_action_next(position)
		
		var next_action = entity.next_action
	
func show_opponent_turn() -> void:
	var opponents = entity_handler.get_opponents()
	
	for opponent in opponents:
		var next_action = opponent.next_action
		
		if next_action == null:
			continue
		
		var side = next_action['side']
		var target = next_action['target']
		var effects = next_action['effects']
				
		for effect in effects:
			if effect['type'] == ActionData.TYPES.move_action:
				tile_handler.display_movement_pattern(target, side, effect['pattern'])
			elif effect['type'] == ActionData.TYPES.area_attack:
				tile_handler.display_area_pattern(target, side, effect['pattern'])

func execute_opponent_turn() -> void:
	var opponents = entity_handler.get_opponents()
	
	for opponent in opponents:
		var next_action = opponent.next_action
		
		if next_action == null:
			continue
		
		var side = next_action['side']
		var target = next_action['target']
		var effects = next_action['effects']
				
		for effect in effects:
			if effect['type'] == ActionData.TYPES.move_action:
				tile_handler.execute_movment_action(target, side, effect['pattern'])
				pass
			elif effect['type'] == ActionData.TYPES.area_attack:
				print('attack')
				pass
