extends "res://Scripts/BattleScripts/entity.gd"


func select_attack():
	# Add attack selection through some function to target the player not just random, well... attacks themself need to be implemented
	return

func set_entity_attributes(difficulty:BattleGlobals.BattleDifficulty):
	available_spawn_positions=EntityData["ENTITY_SPAWN_POSSITIONS"][entity_name]
	health=EntityData["ENEMY_ATTRIBUTES"][entity_name][difficulty]["health"]
	resistances=EntityData["ENEMY_ATTRIBUTES"][entity_name][difficulty]["resistances"]
	
