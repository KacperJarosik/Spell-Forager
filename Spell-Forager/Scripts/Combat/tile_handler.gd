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
		return player_side[side_position.y][side_position.x]
	else:
		return opponent_side[side_position.y][side_position.x]
		
func get_tile_status(side_position : Vector2i, side :  EntityData.SIDE) -> bool:
	if side == EntityData.SIDE.player:
		return player_side[side_position.y][side_position.x].is_free()
	else:
		return opponent_side[side_position.y][side_position.x].is_free()

func get_all_available_tiles(side :  EntityData.SIDE) -> Array:
	var available_tiles : Array = []
	for y in range(3):
		available_tiles.append([])
		for x in range(3):
			if get_tile_status(Vector2i(x, y), side):
				available_tiles[y].append(1)
			else:
				available_tiles[y].append(0)
	
	return available_tiles

func get_random_available_tile_from_selected_tiles(selected_tiles : Array, side : EntityData.SIDE) -> Tile:
	var all_available_tiles : Array = get_all_available_tiles(side)
	
	var available_tiles : Array = []
	for y in range(3):
		for x in range(3):
			if selected_tiles[y][x] == 1 and all_available_tiles[y][x] == 1:
				available_tiles.append(Vector2i(x, y))
	
	if available_tiles.size() > 0:
		var random_index : int = randi() % available_tiles.size()
		var random_position : Vector2i = available_tiles[random_index]
		return get_tile(random_position, side)
	else:
		return null

func get_random_available_side_position_from_selected_tiles(selected_tiles : Array, side : EntityData.SIDE) -> Vector2i:
	var all_available_tiles : Array = get_all_available_tiles(side)
	
	var available_tiles : Array = []
	for y in range(3):
		for x in range(3):
			if selected_tiles[y][x] == 1 and all_available_tiles[y][x] == 1:
				available_tiles.append(Vector2i(x, y))
	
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
	
func get_tiles_around(center_pos : Vector2i, side : EntityData.SIDE) -> Dictionary:
	var tiles : Dictionary = {}
	
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			var tile_side = side 
			var offset = Vector2i(dx, dy)
			var neighbor_pos = center_pos + offset
			
			if side == EntityData.SIDE.player:
				if neighbor_pos.x > 2:
					neighbor_pos.x = 0
					tile_side = EntityData.SIDE.opponent
			else:
				if neighbor_pos.x < 0:
					neighbor_pos.x = 2
					tile_side = EntityData.SIDE.player
			
			if neighbor_pos.x < 0 or neighbor_pos.x > 2 or neighbor_pos.y < 0 or neighbor_pos.y > 2:
				continue

			var tile : Node = get_tile(neighbor_pos, tile_side)
			tiles[offset] = tile

	return tiles

# 0 - no | 1 - yes #
func display_base_pattern(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if area_pattern[y][x] == 1:
			tile.show_base_sprite()

# 0 - no | 1 - yes #
func display_area_pattern(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if area_pattern[y][x] == 1:
			tile.show_area_sprite()

# 0 - none | 1 - up | 2 - down | 3 - left | 4 - right #
func display_move_pattern(side_position : Vector2i, side : EntityData.SIDE, move_pattern : Array) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if move_pattern[y][x] == 1:
			var target_offset : Vector2i = tile.side_position + Vector2i(0, -1)
			var tile_status
			if target_offset.x < 0 or target_offset.x > 2 or target_offset.y < 0 or target_offset.y > 2:
				tile_status = false
			else:
				tile_status = get_tile_status(target_offset, side)
				
			if tile_status:
				tile.show_move_sprite()
				tile.rotate_move_sprite(0)
			else:
				tile.show_collision_sprite()
				tile.rotate_collision_sprite(0)
		elif move_pattern[y][x] == 2:
			var target_offset : Vector2i = tile.side_position + Vector2i(0, 1)
			var tile_status
			if target_offset.x < 0 or target_offset.x > 2 or target_offset.y < 0 or target_offset.y > 2:
				tile_status = false
			else:
				tile_status = get_tile_status(target_offset, side)
			
			if tile_status:
				tile.show_move_sprite()
				tile.rotate_move_sprite(180)
			else:
				tile.show_collision_sprite()
				tile.rotate_collision_sprite(180)
		elif move_pattern[y][x] == 3:
			var target_offset : Vector2i = tile.side_position + Vector2i(-1, 0)
			var tile_status
			if target_offset.x < 0 or target_offset.x > 2 or target_offset.y < 0 or target_offset.y > 2:
				tile_status = false
			else:
				tile_status = get_tile_status(target_offset, side)
			
			if tile_status:
				tile.show_move_sprite()
				tile.rotate_move_sprite(270)
			else:
				tile.show_collision_sprite()
				tile.rotate_collision_sprite(270)
		elif move_pattern[y][x] == 4:
			var target_offset : Vector2i = tile.side_position + Vector2i(1, 0)
			var tile_status
			if target_offset.x < 0 or target_offset.x > 2 or target_offset.y < 0 or target_offset.y > 2:
				tile_status = false
			else:
				tile_status = get_tile_status(target_offset, side)
			
			if tile_status:
				tile.show_move_sprite()
				tile.rotate_move_sprite(90)
			else:
				tile.show_collision_sprite()
				tile.rotate_collision_sprite(90)

# 0 - no | 1 - yes #
func execute_area_attack_action(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array, haracteristics : Dictionary) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if area_pattern[y][x] == 0:
			continue
		
		var entity = tile.get_entity()
		
		if entity == null:
			continue
		
		entity.current_health = entity.current_health - haracteristics['damage']
		entity.update_health_bar()

# 0 - no | 1 - yes #
func execute_area_effect_action(side_position : Vector2i, side : EntityData.SIDE, area_pattern : Array, haracteristics : Dictionary) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if area_pattern[y][x] == 0:
			continue
		
		var entity = tile.get_entity()
		
		if entity == null:
			continue
			
		var type     = haracteristics['type']
		var damage   = haracteristics['damage']
		var strength = haracteristics['strength']
		var duration = haracteristics['duration']
		
		if type == 'bleed':
			var resistance = entity.resistances['bleed']['protection']
			var chance = (strength - resistance) * 100
			var needed_chance = randi() % 100
			
			if chance >= needed_chance:
				entity.effects['bleed'].damage = damage
				entity.effects['bleed'].duration = duration
			
		elif type == 'poison':
			var resistance = entity.resistances['poison']['protection']
			var chance = (strength - resistance) * 100
			var needed_chance = randi() % 100
			
			if chance >= needed_chance:
				entity.effects['poison'].damage = damage
				entity.effects['poison'].duration = duration
			
		elif type == 'burn':
			var resistance = entity.resistances['burn']['protection']
			var chance = (strength - resistance) * 100
			var needed_chance = randi() % 100
			
			if chance >= needed_chance:
				entity.effects['burn'].damage = damage
				entity.effects['burn'].duration = duration
			
		elif type == 'frost':
			var resistance = entity.resistances['frost']['protection']
			var chance = (strength - resistance) * 100
			var needed_chance = randi() % 100
			
			if chance >= needed_chance:
				entity.effects['frost'].damage = damage
				entity.effects['frost'].duration = duration
		
		entity.update_health_bar()
		entity.update_effect_indicators()

# 0 - none | 1 - up | 2 - down | 3 - left | 4 - right #
func execute_move_action(side_position : Vector2i, side : EntityData.SIDE, move_pattern : Array, haracteristics : Dictionary) -> void:
	var tiles : Dictionary = get_tiles_around(side_position, side)
	
	for offset in tiles.keys():
		var x = offset.x + 1
		var y = offset.y + 1
		
		var tile = tiles[offset]
		if not tile.is_free():
			var entity = tile.get_entity()
			
			var move_offset : Vector2i
			if move_pattern[y][x] == 1:
				move_offset = Vector2i(0, -1)
			elif move_pattern[y][x] == 2:
				move_offset = Vector2i(0, 1)
			elif move_pattern[y][x] == 3:
				move_offset = Vector2i(-1, 0)
			elif move_pattern[y][x] == 4:
				move_offset = Vector2i(1, 0)
			else:
				continue
				
			var new_tile_side_position = (tile.side_position + move_offset)
			if new_tile_side_position.x < 0 or new_tile_side_position.x > 2 or new_tile_side_position.y < 0 or new_tile_side_position.y > 2:
				var impact = haracteristics['impact']
				if entity != null:
					entity.current_health -= impact
					entity.update_health_bar()
				continue
				
			var next_tile = get_tile(new_tile_side_position, tile.side)
			if next_tile.is_free():
				tile.remove_entity()
				next_tile.set_entity(entity)
			else:
				var impact = haracteristics['impact']
				var next_entity = next_tile.get_entity()
				if entity != null:
					entity.current_health -= impact
					entity.update_health_bar()
				if next_entity != null:
					next_entity.current_health -= impact
					next_entity.update_health_bar()

func get_all_entities_with_positions() -> Array:
	var entities : Array = []
	
	for side in EntityData.SIDE.values():
		for y in range(3):
			for x in range(3):
				var pos = Vector2i(x, y)
				var tile = get_tile(pos, side)
				var entity = tile.get_entity()
				
				if entity != null:
					entities.append({
						"side": side,
						"position": pos,
						"entity": entity
					})
	return entities

func get_all_features_with_positions() -> Array:
	var features : Array = []
	
	for side in EntityData.SIDE.values():
		for y in range(3):
			for x in range(3):
				var pos = Vector2i(x, y)
				var tile = get_tile(pos, side)
				var entity = tile.get_entity()
				
				if entity != null and entity is Feature:
					features.append({
						"side": side,
						"position": pos,
						"entity": entity
					})
	return features

func get_all_opponents_with_positions() -> Array:
	var opponents : Array = []
	
	for side in EntityData.SIDE.values():
		for y in range(3):
			for x in range(3):
				var pos = Vector2i(x, y)
				var tile = get_tile(pos, side)
				var entity = tile.get_entity()
				
				if entity != null and entity is Opponent:
					opponents.append({
						"side": side,
						"position": pos,
						"entity": entity
					})
	return opponents
