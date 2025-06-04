class_name TileHandler
extends Node

var player_side
var opponent_side

func _ready() -> void:
	initialize_tile_sets()

func initialize_tile_sets():
	player_side = [
		[$p_x0_y0, $p_x1_y0, $p_x2_y0],
		[$p_x0_y1, $p_x1_y1, $p_x2_y1],
		[$p_x0_y2, $p_x1_y2, $p_x2_y2]
	]
	
	opponent_side = [
		[$o_x0_y0, $o_x1_y0, $o_x2_y0],
		[$o_x0_y1, $o_x1_y1, $o_x2_y1],
		[$o_x0_y2, $o_x1_y2, $o_x2_y2]
	]

func get_tile(side_position : Vector2i, side :  EntityData.SIDE) -> Tile:
	if side == EntityData.SIDE.player:
		return player_side[side_position.x][side_position.y]
	else:
		return opponent_side[side_position.x][side_position.y]
		
func get_tile_status(side_position : Vector2i, side :  EntityData.SIDE) -> bool:
	if side == EntityData.SIDE.player:
		return player_side[side_position.x][side_position.y].is_free()
	else:
		return opponent_side[side_position.x][side_position.y].is_free()

func get_all_available_tiles(side :  EntityData.SIDE) -> Array:
	var available_tiles : Array = []
	for i in range(3):
		available_tiles.append([])
		for j in range(3):
			if get_tile_status(Vector2i(i, j), side):
				available_tiles[i].append(1)
			else:
				available_tiles[i].append(0)
	
	return available_tiles

func get_random_available_tile_from_selected_tiles(selected_tiles : Array, side : EntityData.SIDE) -> Tile:
	var all_available_tiles : Array = get_all_available_tiles(side)
	
	var available_tiles : Array = []
	for i in range(3):
		for j in range(3):
			if selected_tiles[i][j] == 1 and all_available_tiles[i][j] == 1:
				available_tiles.append(Vector2i(i, j))
	
	if available_tiles.size() > 0:
		var random_index : int = randi() % available_tiles.size()
		var random_position : Vector2i = available_tiles[random_index]
		return get_tile(random_position, side)
	else:
		return null

func get_random_available_side_position_from_selected_tiles(selected_tiles : Array, side : EntityData.SIDE) -> Vector2i:
	var all_available_tiles : Array = get_all_available_tiles(side)
	
	var available_tiles : Array = []
	for i in range(3):
		for j in range(3):
			if selected_tiles[i][j] == 1 and all_available_tiles[i][j] == 1:
				available_tiles.append(Vector2i(i, j))
	
	if available_tiles.size() > 0:
		var random_index : int = randi() % available_tiles.size()
		return available_tiles[random_index]
	else:
		return Vector2i(-1, -1)

func set_entity_on_tile(side_position : Vector2i, side :  EntityData.SIDE, entity : Entity) -> void:
	var tile : Tile = get_tile(side_position, side)
	tile.set_entity(entity)

func get_entity_on_tile(side_position : Vector2i, side :  EntityData.SIDE) -> Entity:
	var tile : Tile = get_tile(side_position, side)
	var entity : Entity = tile.get_entity()
	return entity
		
func remove_entity_on_tile(side_position : Vector2i, side :  EntityData.SIDE) -> void:
	var tile : Tile = get_tile(side_position, side)
	tile.remove_entity()
	
func get_tiles_around(side_position : Vector2i, side : EntityData.SIDE) -> Array[Tile]:
	var tiles : Array[Tile] = []
	
	# Define directions relative to the current tile position
	var directions = [
		Vector2i(0, 0),  
		Vector2i(0, 1),  # Up
		Vector2i(1, 1),  # Up-right
		Vector2i(1, 0),  # Right
		Vector2i(1, -1), # Down-right
		Vector2i(0, -1), # Down
		Vector2i(-1, -1),# Down-left
		Vector2i(-1, 0), # Left
		Vector2i(-1, 1)  # Up-left
	]
	
	for direction in directions:
		var neighbor_position = side_position + direction
		var neighbor_side
		
		if side == EntityData.SIDE.player:
			if neighbor_position.y >= 3: 
				neighbor_position.y -= 3 
				neighbor_side = EntityData.SIDE.opponent
			else:
				neighbor_side = EntityData.SIDE.player
		elif side == EntityData.SIDE.opponent:
			if neighbor_position.y <= -1:
				neighbor_position.y += 3
				neighbor_side = EntityData.SIDE.player
			else:
				neighbor_side = EntityData.SIDE.opponent
		
		var neighbor_tile = get_tile(neighbor_position, neighbor_side)
		if neighbor_tile:
			tiles.append(neighbor_tile)
	
	return tiles
	
func display_area_pattern(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array) -> void:
	var tiles : Array[Tile] = get_tiles_around(side_position, side)
	for tile in tiles:
		if area_pattern[tile.side_position.y][tile.side_position.x] == 1:
			tile.show_area_sprite()

# 0 - none | 1 - up | 2 - down | 3 - left | 4 - right #
func display_movement_pattern(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array) -> void:
	var tiles : Array[Tile] = get_tiles_around(side_position, side)
	for tile in tiles:
		if area_pattern[tile.side_position.y][tile.side_position.x] == 1:
			tile.show_movement_sprite()
			tile.rotate_movement_sprite(0)
		elif area_pattern[tile.side_position.y][tile.side_position.x] == 2:
			tile.show_movement_sprite()
			tile.rotate_movement_sprite(180)
		elif area_pattern[tile.side_position.y][tile.side_position.x] == 3:
			tile.show_movement_sprite()
			tile.rotate_movement_sprite(270)
		elif area_pattern[tile.side_position.y][tile.side_position.x] == 4:
			tile.show_movement_sprite()
			tile.rotate_movement_sprite(90)
