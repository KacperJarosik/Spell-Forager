class_name FlowHandler
extends Node

signal skip_turn_success

signal battle_ended()

@onready var player_data = preload("res://Data/Entity/player_data.tres")

@onready var   tile_handler : TileHandler   = get_node("TileHandler")
@onready var entity_handler : EntityHandler = get_node("EntityHandler")

@onready var    top_bar_ui : Control = get_node("UI/TopBarUI")
@onready var bottom_bar_ui : Control = get_node("UI/BottomBarUI")

@onready var container : Container = get_node("UI/BottomBarUI/HBoxContainer/CenterPanel/Container")

@onready var card_pile_data : CardPileData  = CardPileData.new()
@onready var card_hand_data : CardHandData  = CardHandData.new()

var battle_status : bool = true

var player_turn_status : bool = false

func _ready() -> void:
	if entity_handler:
		entity_handler.entity_removed.connect(_on_entity_removed)

	if bottom_bar_ui.left_panel:
		bottom_bar_ui.left_panel.skip_turn_request.connect(_on_skip_turn_request)
	
	if container:
		container.card_play_request.connect(_on_card_play_request)

func _on_entity_removed() -> void:
	if entity_handler.is_player_defeated() or entity_handler.all_enemies_defeated():
		battle_ended.emit()

func _on_skip_turn_request() -> void:
	skip_turn_success.emit()

func _on_card_play_request(card_ui: CardUI) -> void:
	if not player_turn_status:
		container._on_reparent_request(card_ui)
		return

	var player = entity_handler.get_player()
	if player.current_energy < card_ui.card_data.cost:
		container._on_reparent_request(card_ui)
		return

	card_ui.play_card(card_ui.target)
	container.remove_card(card_ui)
		
	player.current_energy = player.current_energy - card_ui.card_data.cost
	
	if player.current_energy <= 0:
		bottom_bar_ui.left_panel.skip_turn_request.emit()
	
	bottom_bar_ui.left_panel.set_label_text(str(player.current_energy))
	
func load_player() -> void:
	var scene = load("res://Scenes/Entity/Player/player.tscn").instantiate()
	
	scene.base_health = player_data.base_health
	scene.current_health = player_data.current_health

	scene.base_energy = player_data.base_energy
	scene.current_energy = player_data.current_energy
	
	scene.resistances = player_data.resistances
	
	var current_side = EntityData.SIDE.player
	var current_position = ActionData.AREA_PATTERNS[1]
	var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position,  current_side)
	
	if side_position != Vector2i(-1, -1):
		tile_handler.set_entity_on_tile(side_position, EntityData.SIDE.player, scene)
		
	entity_handler.set_player(scene)

func save_player() -> void:
	var player = entity_handler.get_player()
	if player:
		player_data.current_health = player.current_health
		player_data.current_energy = player.current_energy

func generate_room(region : RoomGlobals.region, difficulty : RoomGlobals.difficulty) -> void:

	var opponents: Array[Opponent] = []

	var opponent_data_dict = EntityData.OPPONENTS_BY_REGION[region][difficulty]
	var opponent_keys = opponent_data_dict.keys()
	var number_of_opponents = randi_range(1, 3)

	for i in range(number_of_opponents):
		var name_enum = opponent_keys.pick_random()
		var data = opponent_data_dict[name_enum]

		var scene = load(data["scene"]).instantiate()
		scene.base_health = data["health"]
		scene.current_health = data["health"]
		scene.resistances = data["resistances"]
		scene.actions = data["actions"]

		var current_side = EntityData.SIDE.opponent
		var current_position = data["spawn"]
		var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, current_side)

		if side_position != Vector2i(-1, -1):
			tile_handler.set_entity_on_tile(side_position, current_side, scene)
			opponents.append(scene)

	var features: Array[Feature] = []
	var feature_data_dict = EntityData.FEATURES_BY_REGION[region][difficulty]
	var feature_keys = feature_data_dict.keys()

	for side in [EntityData.SIDE.player, EntityData.SIDE.opponent]:
		var features_per_side = randi_range(0, 2)
		for i in range(features_per_side):
			var name_enum = feature_keys.pick_random()
			var data = feature_data_dict[name_enum]

			var scene = load(data["scene"]).instantiate()
			scene.base_health = data["health"]
			scene.current_health = data["health"]
			scene.resistances = data["resistances"]

			var current_position = data["spawn"]
			var side_position = tile_handler.get_random_available_side_position_from_selected_tiles(current_position, side)

			if side_position != Vector2i(-1, -1):
				tile_handler.set_entity_on_tile(side_position, side, scene)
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
		
		card_data.image = card['image']
	
		card_data.cost = card['cost']
		card_data.name = card['name']
		card_data.description = card['description']
		
		card_data.actions = card['actions']
		
		card_pile_data.add_card(card_data)
	
	card_pile_data.shuffle()

# // // //

func start_battle() -> void:
	shuffle()

	while battle_status:
		top_bar_ui.set_label_text("declare_opponent_turn")
		await declare_opponent_turn()

		top_bar_ui.set_label_text("show_opponent_turn")
		await show_opponent_turn()

		top_bar_ui.set_label_text("execute_player_turn")
		await execute_player_turn()

		top_bar_ui.set_label_text("apply_feature_effects")
		await apply_feature_effects()

		top_bar_ui.set_label_text("apply_opponent_effects")
		await apply_opponent_effects()
		
		top_bar_ui.set_label_text("execute_opponent_turn")
		await execute_opponent_turn()

		top_bar_ui.set_label_text("apply_player_effects")
		await apply_player_effects()

# // // //

func declare_opponent_turn() -> void:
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
				tile_handler.display_base_pattern(absolute_target, side, GlobalFunctions.convert_move_pattern_to_area_pattern(effect['pattern']))
				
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


func apply_player_effects() -> void:
	var player = entity_handler.get_player()
	if not player:
		return
	
	for effect_name in player.effects.keys():
		var effect = player.effects[effect_name]
		if effect.duration > 0:
			await player.apply_shader(effect_name)
			await get_tree().create_timer(1.5).timeout
			player.current_health -= effect.damage
			player.update_health_bar()
			effect.duration -= 1

func apply_opponent_effects() -> void:
	var opponents = entity_handler.get_opponents()
	
	for opponent in opponents:
		for effect_name in opponent.effects.keys():
			if opponent == null:
				break
			var effect = opponent.effects[effect_name]
			if effect.duration > 0:
				await opponent.apply_shader(effect_name)
				await get_tree().create_timer(1.5).timeout
				if opponent == null:
					break
				opponent.current_health -= effect.damage
				opponent.update_health_bar()
				effect.duration -= 1

func apply_feature_effects() -> void:
	var features = entity_handler.get_features()
	
	for feature in features:
		for effect_name in feature.effects.keys():
			var effect = feature.effects[effect_name]
			if effect.duration > 0:
				await feature.apply_shader(effect_name)
				await get_tree().create_timer(1.5).timeout
				feature.current_health -= effect.damage
				feature.update_health_bar()
				effect.duration -= 1

func execute_player_turn() -> void:
	await hand()
	await health()
	await energy()

	player_turn_status = true
	await skip_turn_success
	player_turn_status = false

# // // //

func hand() -> void:
	if 5 >= card_hand_data.size() + 1:
		await draw()

	if 5 >= card_hand_data.size() + 1:
		await draw()

	if 5 >= card_hand_data.size() + 1:
		await draw()

func draw() -> void:
	var card_data = card_pile_data.remove_card()
	card_hand_data.add_card(card_data)
	container.add_card(card_data)
	
	await play_sound(card_draw_sounds[randi() % card_draw_sounds.size()])
	await get_tree().create_timer(1).timeout

func health() -> void:
	var player = entity_handler.get_player()
	if player.base_health >= player.current_health + 1:
		player.current_health += 1

	if player.base_health >= player.current_health + 1:
		player.current_health += 1

func energy() -> void:
	var player = entity_handler.get_player()
	if player.base_energy >= player.current_energy + 1:
		player.current_energy += 1

	if player.base_energy >= player.current_energy + 1:
		player.current_energy += 1

	if player.base_energy >= player.current_energy + 1:
		player.current_energy += 1

	if player.base_energy >= player.current_energy + 1:
		player.current_energy += 1

func shuffle() -> void:
	card_pile_data.shuffle()
	await play_sound(card_shuffle_sounds[randi() % card_shuffle_sounds.size()])
	await get_tree().create_timer(1).timeout

# // // //

@onready var music_player = $MusicPlayer
@onready var sfx_player   = $SFXPlayer

@onready var combat_background_songs: Array[AudioStream] = [
	preload("res://Sounds/Combat/combat_background1.ogg"),
	preload("res://Sounds/Combat/combat_background2.ogg"),
]

@onready var card_draw_sounds: Array[AudioStream] = [
	preload("res://Sounds/Combat/Draw/card_draw1.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw2.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw3.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw4.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw5.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw6.ogg"),
	preload("res://Sounds/Combat/Draw/card_draw7.ogg"),
]

@onready var card_select_sounds: Array[AudioStream] = [
	preload("res://Sounds/Combat/Select/card_select1.ogg"),
	preload("res://Sounds/Combat/Select/card_select2.ogg"),
	preload("res://Sounds/Combat/Select/card_select3.ogg"),
	preload("res://Sounds/Combat/Select/card_select4.ogg"),
	preload("res://Sounds/Combat/Select/card_select5.ogg"),
	preload("res://Sounds/Combat/Select/card_select6.ogg"),
	preload("res://Sounds/Combat/Select/card_select7.ogg"),
	preload("res://Sounds/Combat/Select/card_select8.ogg"),
]

@onready var card_shuffle_sounds: Array[AudioStream] = [
	preload("res://Sounds/Combat/Shuffle/card_shuffle1.ogg"),
	preload("res://Sounds/Combat/Shuffle/card_shuffle2.ogg"),
	preload("res://Sounds/Combat/Shuffle/card_shuffle3.ogg"),
	preload("res://Sounds/Combat/Shuffle/card_shuffle4.ogg"),
]

# // // //

func play_music() -> void:
	var music = combat_background_songs[randi() % combat_background_songs.size()]
	music_player.stream = music
	music_player.play()

	music_player.connect("finished", play_music)

func play_sound(sound_stream):
	sfx_player.stream = sound_stream
	sfx_player.play()

# // // //
