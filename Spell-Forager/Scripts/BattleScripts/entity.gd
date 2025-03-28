extends Node2D
var health = 20
var resistances = {
	"bleed" : 50,
	"poison" : 50,
	"move" : 50
}
var available_spawn_positions = [[1,1,1],[1,1,1],[1,1,1]]
var entity_name = "null"

var tile


func attack():
	return

func set_entity_attributes(difficulty:BattleGlobals.BattleDifficulty):
	return
