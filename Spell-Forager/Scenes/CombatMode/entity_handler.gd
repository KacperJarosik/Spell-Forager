class_name EntityHandler
extends Node

var player : Player

var opponents : Array[Opponent]
var features : Array[Feature]

@onready var tile_handler : TileHandler = get_parent().get_node("TileHandler")

func is_player_defeated() -> bool:
	return false
	
func all_enemies_defeated() -> bool:
	return false
	
func set_player(_player : Player) -> void:
	player = _player
	
func set_opponents(_opponents : Array[Opponent]) -> void:
	opponents = _opponents
	
func set_features(_features : Array[Feature]) -> void:
	features = _features

func get_player() -> Player:
	return player
	
func get_opponents() -> Array[Opponent]:
	return opponents
	
func get_features() -> Array[Feature]:
	return features
