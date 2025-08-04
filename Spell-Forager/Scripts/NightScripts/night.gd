extends Node2D

@onready var ui   = $CanvasLayer/UiNight
@onready var map  = $CanvasLayer/UiNight/HBoxContainer/Panel3/MarginContainer/NightMap
@onready var menu = $CanvasLayer/Menu

@onready var end_night_button = $CanvasLayer/EndNightButton
@onready var end_combat_button = $CanvasLayer/EndCombatButton

@onready var canvas_layer = $CanvasLayer
@onready var fade_rect    = $CanvasLayer/FadeRect
@onready var music_player = $MusicPlayer
@onready var sfx_player   = $SFXPlayer

@onready var sound_chest_open  = preload("res://Sounds/Night/chest_open.ogg")
@onready var sound_chest_close = preload("res://Sounds/Night/chest_close.ogg")
@onready var sound_room_switch = preload("res://Sounds/Night/room_enter.ogg")

@onready var scene_corridor = preload("res://Scenes/NightScenes/corridor.tscn")
@onready var scene_room     = preload("res://Scenes/NightScenes/room.tscn")
@onready var scene_main_map = preload("res://Scenes/MainMapScenes/main_map.tscn")
@onready var scene_enemy    = preload("res://Scenes/NightScenes/enemy_night.tscn")

@onready var texture_room_center    = preload("res://Sprites/NightSprites/Ui/Map/5.png")
@onready var texture_room_current   = preload("res://Sprites/NightSprites/Ui/Map/6.png")
@onready var texture_room_completed = preload("res://Sprites/NightSprites/Ui/Map/7.png")

@onready var chest_loot = preload("res://Scenes/NightScenes/chest_loot.tscn")

var room_states      = []
var room_connections = []

var last_room:    Vector2
var current_room: Vector2
var next_room:    Vector2

var in_completed_room = true
var has_drawn_current_room = false

var current_room_instance: Node2D 
var corridor_instance:     Node2D
var room_tile_references = {}

func _ready() -> void:
	end_night_button.pressed.connect(_end_night)
	end_combat_button.pressed.connect(_end_combat)

	ui.open_menu.connect(_on_menu_open)
	map.clicked_room.connect(_on_map_room_clicked)

	room_states = map.room_states
	room_connections = map.room_connections
	room_tile_references = map.room_center_tile_nodes

	_on_room_entered(room_states[0][1])
	_on_room_completion()
	
	menu.z_index = 100
	music_player.play()

func _process(delta: float) -> void:
	if current_room != Vector2(-1, -1) and not has_drawn_current_room:
		room_tile_references[current_room].texture = texture_room_current
		has_drawn_current_room = true

func _on_map_room_clicked(target_room: Vector2):
	if in_completed_room:
		var is_connected    := false
		var corridor_length := 0

		for connection in room_connections:
			if target_room in connection and current_room in connection and current_room != target_room:
				is_connected = true
				corridor_length = get_manhattan_distance(target_room, current_room)
		
		if is_connected:
			in_completed_room = false
			last_room = current_room
			current_room = Vector2(-1, -1)
			next_room = target_room

			corridor_instance = scene_corridor.instantiate()
			corridor_instance.exited_corridor.connect(_on_corridor_exited)
			corridor_instance.corridor_length = int(corridor_length / 3)
			
			await _fade_to_black()
			self.remove_child(current_room_instance)
			self.add_child(corridor_instance)
			await _fade_from_black()

			music_player.pitch_scale = 1.2
			has_drawn_current_room = false

			for room in room_states:
				room_tile_references[room[1]].texture = texture_room_completed if room[0] else texture_room_center

func _on_corridor_exited(exit_side: int):
	await _fade_to_black()
	self.remove_child(corridor_instance)

	if exit_side == 0:
		_on_room_entered(last_room)

	if exit_side == 1:
		_on_room_entered(next_room)

func _on_encounter_started():
	ui.visible = false
	music_player.stop()

func _on_encounter_ended():
	ui.visible = true
	music_player.play()
	_on_room_completion()

func _on_room_completion():
	in_completed_room = true
	for room in room_states:
		if not room[0] and room[1] == current_room:
			room[0] = true

func _on_room_entered(room_position: Vector2):
	music_player.pitch_scale = 1.0
	current_room = room_position

	current_room_instance = scene_room.instantiate()
	current_room_instance.encounter_started.connect(_on_encounter_started)
	current_room_instance.encounter_ended.connect(_on_encounter_ended)
	current_room_instance.chest_opened.connect(_on_chest_opened)

	for room in room_states:
		if room[0] and current_room == room[1]:
			in_completed_room = true

	if not in_completed_room:
		var enemy = scene_enemy.instantiate()
		enemy.position = Vector2(1000, 800)
		current_room_instance.add_child(enemy) 

	_fade_from_black()
	self.add_child(current_room_instance)

func _end_night():
	get_tree().change_scene_to_packed(scene_main_map)

func _end_combat():
	if has_node("Room"):
		get_node("Room")._on_end_combat()
	elif has_node("Corridor"):
		get_node("Corridor")._on_end_combat()

func get_manhattan_distance(a: Vector2, b: Vector2) -> int:
	return abs(a.x - b.x) + abs(a.y - b.y)

func _on_chest_opened(loot):
	var chest_loot_instance = chest_loot.instantiate()
	
	chest_loot_instance.mouse_filter = Control.MOUSE_FILTER_IGNORE

	_play_sound(sound_chest_open)

	canvas_layer.add_child(chest_loot_instance)
	await get_tree().create_timer(2).timeout
	
	_on_chest_closed(chest_loot_instance)

func _on_chest_closed(chest_loot_instance):
	canvas_layer.remove_child(chest_loot_instance)
	_play_sound(sound_chest_close)

func _play_sound(sound_stream):
	sfx_player.stream = sound_stream
	sfx_player.play()

func _on_menu_open(page: String):
	menu.lastOpenPage = page
	menu.open_close_book()

func _fade_to_black():
	var tween = get_tree().create_tween()
	tween.tween_property(fade_rect, "color", Color(0, 0, 0, 1), 0.8)
	await tween.finished

func _fade_from_black():
	var tween = get_tree().create_tween()
	tween.tween_property(fade_rect, "color", Color(0, 0, 0, 0), 0.8)
	await tween.finished
	
