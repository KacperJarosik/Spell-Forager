class_name EntityHandler
extends Node

var player : Player

var opponents : Array[Opponent]
var features : Array[Feature]

var destroyed : Array[Entity]

@onready var tile_handler : TileHandler = get_parent().get_node("TileHandler")

func is_player_defeated() -> bool:
	return player == null

func all_enemies_defeated() -> bool:
	return opponents.is_empty()
	
func set_player(_player : Player) -> void:
	player = _player
	
func set_opponents(_opponents : Array[Opponent]) -> void:
	opponents = _opponents
	for opponent in opponents:
		opponent.connect("entity_died", Callable(self, "_on_entity_died"))

func set_features(_features : Array[Feature]) -> void:
	features = _features
	for feature in features:
		feature.connect("entity_died", Callable(self, "_on_entity_died"))

func _on_entity_died(entity: Entity) -> void:
	if entity == player:
		player = null
	elif entity in opponents:
		opponents.erase(entity)
	elif entity in features:
		features.erase(entity)
		
	destroyed.append(entity)

func get_player() -> Player:
	return player
	
func get_opponents() -> Array[Opponent]:
	return opponents
	
func get_features() -> Array[Feature]:
	return features

func remove_entity(entity: Entity) -> void:
	if entity in opponents:
		opponents.erase(entity)
		print('op')
	elif entity == player:
		player = null
		print('pl')
	elif entity in features:
		features.erase(entity)
		print('fe')
	destroyed.append(entity)
