class_name FlowHandler
extends Node

signal card_play_success
signal skip_turn_success

signal battle_success(entities : Array[Entity])

@onready var   tile_handler : TileHandler   = get_node("TileHandler")
@onready var entity_handler : EntityHandler = get_node("EntityHandler")

@onready var    top_bar_ui : Control = get_node("UI/TopBarUI")
@onready var bottom_bar_ui : Control = get_node("UI/BottomBarUI")

@onready var container : Container = get_node("UI/BottomBarUI/CenterPanel/Container")

@onready var  combat_info_ui : Control = get_node("UI/CombatInfoUI")
@onready var default_info_ui : Control = get_node("UI/DefaultInfoUI")
@onready var  custom_info_ui : Control = get_node("UI/CustomInfoUI")

@onready var card_pile_data : CardPileData  = CardPileData.new()
@onready var card_hand_data : CardHandData  = CardHandData.new()

var battle_status : bool = false

func _ready() -> void:
	if bottom_bar_ui.left_panel:
		bottom_bar_ui.left_panel.skip_turn_request.connect(_on_skip_turn_request)
	
	if container:
		container.card_play_request.connect(_on_card_play_request)

func _on_skip_turn_request() -> void:
	skip_turn_success.emit()

func _on_card_play_request(card_ui: CardUI) -> void:
	var player = entity_handler.get_player()
	if player.current_energy < card_ui.card_data.cost:
		return

	card_ui.card_data.play(card_ui.target)
	container.remove_card(card_ui)
	
	card_play_success.emit(card_ui)
	
	player.current_energy = player.current_energy - card_ui.card_data.cost
	
	if player.current_energy <= 0:
		bottom_bar_ui.left_panel.skip_turn_request.emit()
	
	bottom_bar_ui.left_panel.set_label_text(str(player.current_energy))
	
# NOTE
# current interpretation designed only for testing
# using predefined data in "res://Data/entity_data.gd"
# TODO
# needs to be updated afeter better player_data storage will be astablished
func load_player() -> void:
	var data = EntityData.ENTITIES["player"]
	
	var scene = load(data["scene"]).instantiate()
	
	scene.health = data["health"]
	scene.resistances = data["resistances"]
	
	scene.base_energy = data["energy"]
	
	var current_side = EntityData.SIDE.player
	var current_position = data["spawn"]
	
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, current_side)
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, current_side, scene)
		
	entity_handler.set_player(scene)

# NOTE
# current interpretation designed only for testing
# using predefined data in "res://Data/predefined_room_data.gd"
# TODO
# needs to be updated afeter better room_data storage will be astablished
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

# NOTE
# current interpretation designed only for testing
# using predefined data in "res://Data/predefined_card_pile_data.gd"
# TODO
# needs to be updated afeter better card_pile storage will be astablished
func load_card_pile(card_pile : Array) -> void:
	for card in card_pile:
		var card_data = CardData.new()
		
		card_data.cost = card['cost']
		card_data.name = card['name']
		card_data.description = card['description']
		
		card_data.actions = card['actions']
		
		card_pile_data.add_card(card_data)
	
	card_pile_data.shuffle()

func updata_battle_status() -> void:
	if entity_handler.is_player_defeated() or entity_handler.all_enemies_defeated():
		battle_status = false
	else:
		battle_status = true

func start_battle() -> void:
	await get_tree().create_timer(2.0).timeout
	
	var player = entity_handler.get_player()
	player.current_energy = player.base_energy
	bottom_bar_ui.left_panel.set_label_text(str(player.current_energy))
	
	battle_status = true
	while battle_status == true:
		top_bar_ui.set_label_text("declaree_opponent_turn")
		await declaree_opponent_turn()
		
		top_bar_ui.set_label_text("show_opponent_turn")
		await show_opponent_turn()
		
		top_bar_ui.set_label_text("execute_player_turn")
		await execute_player_turn()
		
		top_bar_ui.set_label_text("updata_battle_status")
		await updata_battle_status()
		
		if battle_status == false:
			break
			
		top_bar_ui.set_label_text("execute_opponent_turn")
		await execute_opponent_turn()
		
		top_bar_ui.set_label_text("updata_battle_status")
		await updata_battle_status()
		
		if battle_status == false:
			break
		
		top_bar_ui.set_label_text("apply_effects")
		await apply_effects()
		await get_tree().create_timer(2.0).timeout

		top_bar_ui.set_label_text("updata_battle_status")
		await updata_battle_status()
		
		if battle_status == false:
			break
		
		player.current_energy = player.base_energy
		bottom_bar_ui.left_panel.set_label_text(str(player.current_energy))

# NOTE
# current interpretation designed only for testing
# TODO
func execute_player_turn() -> void:
	await skip_turn_success

func apply_effects() -> void:
	var opponents = tile_handler.get_all_entities_with_positions()
	for opponent in opponents:
		var entity = opponent['entity']
		
		for effect in entity.effects:
			var damage   : int = entity.effects[effect].damage
			var duration : int = entity.effects[effect].duration
			
			if duration > 0:
				entity.health = entity.health - damage
				entity.update_health_bar()
				entity.effects[effect].duration = entity.effects[effect].duration - 1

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
		await get_tree().create_timer(1.0).timeout
		var next_action = opponent.next_action
		
		if next_action == null:
			continue
				
		var side = next_action["side"]
		var offset : Vector2i = next_action["target_offset"]
		var effects = next_action["effects"]
		
		var absolute_target = opponent.get_parent().side_position + offset
				
		for effect in effects:
			if effect['type'] == ActionData.TYPES.move_action:
				tile_handler.display_move_pattern(absolute_target, side, effect['pattern'])
				await get_tree().create_timer(2.0).timeout
				tile_handler.display_base_pattern(absolute_target, side, convert_move_pattern_to_area_pattern(effect['pattern']))
				
			elif effect['type'] == ActionData.TYPES.area_attack:
				tile_handler.display_area_pattern(absolute_target, side, effect['pattern'])
				await get_tree().create_timer(2.0).timeout
				tile_handler.display_base_pattern(absolute_target, side, effect['pattern'])
				
			elif effect['type'] == ActionData.TYPES.area_effect:
				tile_handler.display_area_pattern(absolute_target, side, effect['pattern'])
				await get_tree().create_timer(2.0).timeout
				tile_handler.display_base_pattern(absolute_target, side, effect['pattern'])

func execute_opponent_turn() -> void:
	var opponents = entity_handler.get_opponents()
	
	for opponent in opponents:
		await get_tree().create_timer(1.0).timeout
		var next_action = opponent.next_action
		
		if next_action == null:
			continue

		var side = next_action["side"]
		var offset : Vector2i = next_action["target_offset"]
		var effects = next_action["effects"]

		var absolute_target = opponent.get_parent().side_position + offset

		for effect in effects:
			if effect["type"] == ActionData.TYPES.move_action:
				tile_handler.execute_move_action(absolute_target, side, effect["pattern"], effect["haracteristics"])
			elif effect["type"] == ActionData.TYPES.area_attack:
				tile_handler.execute_area_attack_action(absolute_target, side, effect["pattern"], effect["haracteristics"])
			elif effect["type"] == ActionData.TYPES.area_effect:
				tile_handler.execute_area_effect_action(absolute_target, side, effect["pattern"], effect["haracteristics"])

# TODO
# needs to be put into global file
# to eliminate multiple instances of the same code
# across different scripts
func convert_move_pattern_to_area_pattern(move_pattern: Array) -> Array:
	var area_pattern: Array = []
	
	for y in range(3):
		var row: Array = []
		for x in range(3):
			if move_pattern[y][x] == 0:
				row.append(0)
			else:
				row.append(1)
		area_pattern.append(row)
	
	return area_pattern
