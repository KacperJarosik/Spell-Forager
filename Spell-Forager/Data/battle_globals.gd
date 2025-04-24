extends Node
# Available sides for spawning entities
enum BattleSide {friend, hostile}
# Available regions for entity spawn
enum BattleRegion {forrest}
# Available difficulties for battle
enum BattleDifficulty { Novice, Trained, Veteran, Champion }
# Battle dimentions maybe I chose a bad name 
const BATTLE_SIZE = 3
# Max number of enemies in battle
const MAX_ENEMIES_IN_BATTLE = {
	BattleDifficulty.Novice:2,
	BattleDifficulty.Trained:3,
	BattleDifficulty.Veteran:3,
	BattleDifficulty.Champion:4,
}
# Spawn attempt limit to avoid infinite loop while spawning enemies since not every enemy can be spawned anywhere
const BATTLE_SPAWN_ATTEMPT=10
