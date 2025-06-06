class_name FlowHandler
extends Node

@onready var tile_handler   : TileHandler   = get_node("TileHandler")
@onready var entity_handler : EntityHandler = get_node("EntityHandler")

var battle_status : bool = false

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

func start_battle() -> void:
	battle_status = true
	battle_loop()

func updata_battle_status() -> void:
	if entity_handler.is_player_defeated() or entity_handler.all_enemies_defeated():
		battle_status = true
	else:
		battle_status = false

func battle_loop() -> void:
	while battle_status == true:
		player_turn()
		updata_battle_status()
		
		if battle_status == false:
			break
		
		opponent_turn()
		updata_battle_status()
	
func player_turn() -> void:
	pass

func opponent_turn() -> void:
	pass
