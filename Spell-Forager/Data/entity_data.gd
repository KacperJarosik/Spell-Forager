extends Node

const PLAYER_SCENE="res://Scenes/BattleScenes/EntityScenes/Player.tscn"
var PLAYER_SPAWN_COORDINATES = Vector2i(1,1)

# Types of entities
const ENTITIES = {
	"object":OBJECTS,
	"enemies":ENEMIES
}

# All objects
const OBJECTS = {
	"null":"res://Scenes/BattleScenes/EntityScenes/ObjectScenes/rock.tscn",
	"rock":"res://Scenes/BattleScenes/EntityScenes/ObjectScenes/rock.tscn"
}

# All enemies by regions
const ENEMIES = {
	"forrestEnemies":FORREST_ENEMIES
	#Add more enemy regions
}

# Forrest enemies by difficulty
const FORREST_ENEMIES={	
	"novice":FORREST_ENEMIES_NOVICE,
	"trained":FORREST_ENEMIES_TRAINED,
	"veteran":FORREST_ENEMIES_VETERAN,
	"champion":FORREST_ENEMIES_CHAMPION
}

# Scenes for forrest enemies
const FORREST_ENEMIES_NOVICE = {
	"greenSlime":"res://Scenes/BattleScenes/EntityScenes/EnemyScenes/greenSlime.tscn",
}

const FORREST_ENEMIES_TRAINED = {
	"blueSlime":"res://Scenes/BattleScenes/EntityScenes/EnemyScenes/blueSlime.tscn"
}

const FORREST_ENEMIES_VETERAN = {
	
}

const FORREST_ENEMIES_CHAMPION = {
	
}

# Available positions for enemy spawning (rangers should spawn further etc.)
const ENTITY_SPAWN_POSSITIONS = {
	"greenSlime":[
		[1,1,0],
		[1,1,0],
		[1,1,0]],
	"blueSlime":[
		[1,0,0],
		[1,0,0],
		[1,0,0]]
}

# A
const ENEMY_ATTRIBUTES = {
	"greenSlime":{
		BattleGlobals.BattleDifficulty.Novice:  {"health":10,"resistances":{"bleed" : 10,"poison" : 60,"move" : 20}},
		BattleGlobals.BattleDifficulty.Trained: {"health":12,"resistances":{"bleed" : 20,"poison" : 70,"move" : 20}},
		BattleGlobals.BattleDifficulty.Veteran: {"health":14,"resistances":{"bleed" : 30,"poison" : 80,"move" : 30}},
		BattleGlobals.BattleDifficulty.Champion:{"health":16,"resistances":{"bleed" : 40,"poison" : 80,"move" : 30}}},
		
	"blueSlime":{
		BattleGlobals.BattleDifficulty.Novice:  {"health":12,"resistances":{"bleed" : 20,"poison" : 70,"move" : 20}},
		BattleGlobals.BattleDifficulty.Trained: {"health":14,"resistances":{"bleed" : 30,"poison" : 80,"move" : 30}},
		BattleGlobals.BattleDifficulty.Veteran: {"health":16,"resistances":{"bleed" : 40,"poison" : 90,"move" : 40}},
		BattleGlobals.BattleDifficulty.Champion:{"health":18,"resistances":{"bleed" : 50,"poison" : 90,"move" : 40}}}
}
