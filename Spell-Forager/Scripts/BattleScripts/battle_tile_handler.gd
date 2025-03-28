extends Node2D

var FRIENDLY_TILES
var ENEMY_TILES
var ROUND_DISPLAY
var LIVING_ENEMIES=[]
var PLAYER

# TODO: Create a class for all battle methods and have this handler only for data to reduce clutter  

func _ready() -> void:
	initialize_scenes()
	start_battle(BattleGlobals.BattleRegion.forrest,BattleGlobals.BattleDifficulty.Champion)


func initialize_scenes():
		FRIENDLY_TILES =  [
		[$f_x0_y0,$f_x1_y0,$f_x2_y0],
		[$f_x0_y1,$f_x1_y1,$f_x2_y1],
		[$f_x0_y2,$f_x1_y2,$f_x2_y2]
		]
		ENEMY_TILES =  [
		[$e_x0_y0,$e_x1_y0,$e_x2_y0],
		[$e_x0_y1,$e_x1_y1,$e_x2_y1],
		[$e_x0_y2,$e_x1_y2,$e_x2_y2]
		]
		ROUND_DISPLAY=$"../CanvasLayer/Control/RoundDisplayTexture/RichTextLabel"
	
# Spawns player on friendly tiles
func spawn_player():
	var position = EntityData.PLAYER_SPAWN_COORDINATES
	var player = FRIENDLY_TILES[position.x][position.y].spawn_entity(EntityData.PLAYER_SCENE)
	# Assign player to the handler variable
	if player:
		PLAYER=player
	

func spawn_entity_on_tile(position: Vector2i, entity_scene, side:BattleGlobals.BattleSide, entity_name:String, difficulty:BattleGlobals.BattleDifficulty):
	var spawned_entity=null
	if side == BattleGlobals.BattleSide.friend:
		spawned_entity=FRIENDLY_TILES[position.x][position.y].spawn_entity(entity_scene)
	else:
		spawned_entity=ENEMY_TILES[position.x][position.y].spawn_entity(entity_scene)
	# Set entity data
	if spawned_entity:
		spawned_entity.entity_name=entity_name
		spawned_entity.set_entity_attributes(difficulty)
		return spawned_entity

# Returns available enemies to be spawned based on region and difficulty
func get_allowed_enemies(region:BattleGlobals.BattleRegion,difficulty :BattleGlobals.BattleDifficulty):
	var allowed_enemies={}
	while true:
		match region:
			BattleGlobals.BattleRegion.forrest:
				allowed_enemies.merge(EntityData.FORREST_ENEMIES["novice"])
				if difficulty >= BattleGlobals.BattleDifficulty.Trained:
					allowed_enemies.merge(EntityData.FORREST_ENEMIES["trained"])
				if difficulty >= BattleGlobals.BattleDifficulty.Veteran:
					allowed_enemies.merge(EntityData.FORREST_ENEMIES["veteran"])
				if difficulty >= BattleGlobals.BattleDifficulty.Champion:
					allowed_enemies.merge(EntityData.FORREST_ENEMIES["champion"])
				break
			# Default to avoid crashes and bugs
			_:
				allowed_enemies.merge(EntityData.FORREST_ENEMIES["novice"])
				break
	return allowed_enemies

# Returns randomly choosen spawn coordinates for an entity
func get_tile_to_spawn_entity(entity_name):
	var entity_spawn_positions=EntityData.ENTITY_SPAWN_POSSITIONS[entity_name]
	var possible_spawn_positions=[]
	for y in range(BattleGlobals.BATTLE_SIZE):
		for x in range(BattleGlobals.BATTLE_SIZE):
			if entity_spawn_positions[x][y]:
				if ENEMY_TILES[x][y].entity==null:
					possible_spawn_positions.append(Vector2i(x,y))
	if possible_spawn_positions.size()<1:
		return null
	return possible_spawn_positions[randi()%+possible_spawn_positions.size()]

# Gets a random enemy to be spawned from given list
func get_random_enemy(enemy_name_list):
	return enemy_name_list[randi()%+enemy_name_list.size()]

# Spawns entities for the chosen region and difficulty
func spawn_initial_battle_entities(region:BattleGlobals.BattleRegion, difficulty :BattleGlobals.BattleDifficulty):
	var allowed_enemies_scenes = get_allowed_enemies(region,difficulty)
	var allowed_enemies_names=allowed_enemies_scenes.keys()
	var spawn_attempts = 0
	var enemies_spawned = 0
	
	# Add spawning hostile objects later on
	
	# Spawn enemies with limited attempts to not go into infinite loop  ---maybe randomize number of enemies to spawn but not exede max value?---
	while spawn_attempts < BattleGlobals.BATTLE_SPAWN_ATTEMPT and enemies_spawned<BattleGlobals.MAX_ENEMIES_IN_BATTLE[difficulty]:
		var enemy_name = get_random_enemy(allowed_enemies_names)
		var spawn_coordinates = get_tile_to_spawn_entity(enemy_name)
		if spawn_coordinates == null:
			spawn_attempts+=1
			continue
		spawn_attempts=0
		var spawned_enemy=spawn_entity_on_tile(spawn_coordinates,allowed_enemies_scenes[enemy_name],BattleGlobals.BattleSide.hostile,enemy_name,difficulty)
		if spawned_enemy:
			enemies_spawned+=1
			LIVING_ENEMIES.append(spawned_enemy)

	# Spawn the player
		spawn_player()
		
	# Add spawning objects on player side after spawning the player to not interfere with his selected spawnpoint
	
# Selects enemy attack from database
func select_enemy_attacks():
	for enemy in LIVING_ENEMIES:
		enemy.select_attack()

func start_battle(region:BattleGlobals.BattleRegion, difficulty :BattleGlobals.BattleDifficulty):
	# Spawn battle entities
	spawn_initial_battle_entities(region,difficulty)
	
	# TODO: Implement battle loop
	# Battle loop
	#while true:
	#	select_enemy_attacks()	
	# NOTE: Player turn
	# NOTE: Enemy do their attacks 
	# NOTE: After player's and enemies' turn check if if the battle should end since both enemies and player can kill enemies 
	# NOTE: If we add summoned alies they should behave like enemy but their actions should happen before enemies'
