extends Node2D

@onready var player_instance = preload("res://Scenes/NightScenes/player_night.tscn").instantiate()
@onready var combat_instance = preload("res://Scenes/Combat/combat.tscn").instantiate()
@onready var chest_instance  = preload("res://Scenes/NightScenes/chest.tscn").instantiate()

var enemy_instance = null
var enemy_found = false

signal encounter_started()
signal encounter_ended()

signal chest_opened(loot)

const PLAYER_START_POSITION := Vector2(400, 800)
const PLAYER_CAMERA_LIMIT := 1920
const CHEST_POSITION := Vector2(960, 800)

func _ready() -> void:
	_setup_player()
	_setup_chest()

func _setup_player() -> void:
	player_instance.cameraLimit = PLAYER_CAMERA_LIMIT
	player_instance.position = PLAYER_START_POSITION
	add_child(player_instance)

func _setup_chest() -> void:
	chest_instance.position = CHEST_POSITION
	chest_instance.clicked_chest.connect(_on_chest_opened)
	add_child(chest_instance)

func _process(delta: float) -> void:
	_check_for_enemy()

func _check_for_enemy() -> void:
	if not enemy_found:
		enemy_instance = get_node_or_null("EnemyNight")
		if enemy_instance:
			enemy_instance.encounter.connect(_on_encounter)
			enemy_found = true

func _on_encounter():
	enemy_instance.stoped = true
	player_instance.stoped = true
	await get_tree().create_timer(1.0).timeout
	enemy_instance.stoped = false
	player_instance.stoped = false
	chest_instance.visible  = false
	enemy_instance.visible  = false
	player_instance.visible = false
	add_child(combat_instance)

	encounter_started.emit()

	combat_instance.flow_handler.connect("battle_ended", Callable(self, "_on_end_combat"))

func _on_end_combat():
	if combat_instance in get_children():
		remove_child(combat_instance)

	chest_instance.visible  = true

	if enemy_instance in get_children():
		remove_child(enemy_instance)

	player_instance.visible = true
	
	encounter_ended.emit()
	
func _on_chest_opened():
	print("chest opened")
	chest_opened.emit(null)
