extends Node2D

const TILE_SIZE = 100

# NOTE: We can connect tiles for easier attack display
var neighbouring_tiles
var tile_coordinates :Vector2i
# This tile's BattleSide 
var battleSide

var entity = null
enum Direction {up,down,left,right}

func _ready() -> void:
	get_tile_data_from_parent()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	##########TESTING#########
	if event is InputEventMouseButton and event.pressed:
		move_entity(Direction.right)
		if entity == null and event.button_index==2:
			spawn_entity(EntityData.ENTITIES["enemies"]["forrestEnemies"]["novice"]["greenSlime"])
		$TileFrameSprite.visible=false


func spawn_entity(entity_scene):
	var scene = load(entity_scene)  

	if scene and !entity: 
		entity = scene.instantiate()
		entity.set_position(self.position) 
		get_parent().add_child(entity) 
		return entity
	return null
	
# TODO: Connect tiles for easier attack display
func connect_tile_with_other_tiles():
	return

# Sets tile data after instantiating the battle scene
func get_tile_data_from_parent():
	var name = str(get_name())
	tile_coordinates = Vector2i(int(name[3]),int(name[6]))
	if name[0]=="f":
		battleSide = BattleGlobals.BattleSide.friend
	else:
		battleSide = BattleGlobals.BattleSide.hostile
	connect_tile_with_other_tiles()
	
func deal_damage_to_entity(entity, damage: int):
	# NOTE: Add damage type? for excample collision damage would ignore armor and magic resist etc
	# TODO: Add damaging the entity
	# NOTE: Before return check if the entity dies
	return

func move_entity(direction:Direction):	
	if entity:
		var tile_to_move_to
		# Vector for tile offset
		var vector_move_offset={
			Direction.up:Vector2i(0,-1),
			Direction.down:Vector2i(0,1),
			Direction.left:Vector2i(-1,0),
			Direction.right:Vector2i(1,0),
		}
		# Get coordinates of the tile to move to
		var tile_to_move_to_coordinates=tile_coordinates+vector_move_offset[direction];
		
		# Tile out of range check
		if tile_to_move_to_coordinates.x<0 or tile_to_move_to_coordinates.x>BattleGlobals.BATTLE_SIZE or tile_to_move_to_coordinates.y<0 or tile_to_move_to_coordinates.y>BattleGlobals.BATTLE_SIZE:
			return
			
		# Get tile from tile arrays
		if battleSide == BattleGlobals.BattleSide.friend:
			tile_to_move_to = get_parent().FRIENDLY_TILES[tile_to_move_to_coordinates.y][tile_to_move_to_coordinates.x]
		else:
			tile_to_move_to =get_parent().ENEMY_TILES[tile_to_move_to_coordinates.y][tile_to_move_to_coordinates.x]
		
		# Check if tile is occupied
		if tile_to_move_to.entity==null:
			# Move entity to the empty tile
			tile_to_move_to.entity = entity 
			entity.position.y += TILE_SIZE*vector_move_offset[direction].y
			entity.position.x += TILE_SIZE*vector_move_offset[direction].x 
			entity = null  
		else:
			# Entity collosion
			deal_damage_to_entity(entity,0)
			deal_damage_to_entity(tile_to_move_to.entity,0)
