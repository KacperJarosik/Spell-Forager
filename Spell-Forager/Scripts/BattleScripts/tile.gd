class_name Tile
extends Node

var side : EntityData.SIDE
var side_position : Vector2i

var entity : Entity

var projectile_sprite : Sprite2D
var area_sprite 	  : Sprite2D
var move_sprite   : Sprite2D
var collision_sprite  : Sprite2D
var base_sprite 	  : Sprite2D

func _ready() -> void:
	projectile_sprite = $TileProjectileSprite
	area_sprite 	  = $TileAreaSprite
	move_sprite 	  = $TileMoveSprite
	collision_sprite  = $TileCollisionSprite
	base_sprite 	  = $TileBaseSprite
	
	get_tile_information()

func get_tile_information():
	var tile_name = str(get_name())

	if tile_name[0] == 'p':
		side = EntityData.SIDE.player
	else:
		side = EntityData.SIDE.opponent

	side_position = Vector2i(int(tile_name[3]),int(tile_name[6]))

func is_free() -> bool:
	if entity == null:
		return true
	else:
		return false

func set_entity(_entity: Entity) -> void:
	entity = _entity
	add_child(entity)
	
func get_entity() -> Entity:
	return entity
	
func remove_entity() -> void:
	remove_child(entity)
	entity = null

func show_base_sprite() -> void:
	_show_only_sprite(base_sprite)

func show_projectile_sprite() -> void:
	_show_only_sprite(projectile_sprite)

func show_area_sprite() -> void:
	_show_only_sprite(area_sprite)

func show_move_sprite() -> void:
	_show_only_sprite(move_sprite)
	
func show_collision_sprite() -> void:
	_show_only_sprite(collision_sprite)
	
func _show_only_sprite(sprite_to_show : Sprite2D) -> void:
	collision_sprite.visible = false
	projectile_sprite.visible = false
	area_sprite.visible = false
	move_sprite.visible = false
	base_sprite.visible = false
	
	sprite_to_show.visible = true

func rotate_base_sprite(degrees : int) -> void:
	base_sprite.rotation_degrees = degrees

func rotate_projectile_sprite(degrees : int) -> void:
	projectile_sprite.rotation_degrees = degrees

func rotate_area_sprite(degrees : int) -> void:
	area_sprite.rotation_degrees = degrees

func rotate_move_sprite(degrees : int) -> void:
	move_sprite.rotation_degrees = degrees
	
func rotate_collision_sprite(degrees : int) -> void:
	collision_sprite.rotation_degrees = degrees

# NOTE
# current interpretation designed only for testing
# it requires better visibility
# TODO
# needs to be updated with better animations and textures
func _on_area_2d_mouse_entered() -> void:
	var tile_handler   : TileHandler = get_parent()
	
	if entity == null:
		return
		
	if entity is not Opponent:
		return
	
	var next_action = entity.next_action
		
	if next_action == null:
		return
		
	var side = next_action["side"]
	var offset : Vector2i = next_action["target_offset"]
	var effects = next_action["effects"]
	
	var absolute_target = entity.get_parent().side_position + offset
	
	for effect in effects:
		if effect['type'] == ActionData.TYPES.move_action:
			tile_handler.display_move_pattern(absolute_target, side, effect['pattern'])
			await get_tree().create_timer(1.0).timeout
			tile_handler.display_base_pattern(absolute_target, side, convert_move_pattern_to_area_pattern(effect['pattern']))
				
		elif effect['type'] == ActionData.TYPES.area_attack:
			tile_handler.display_area_pattern(absolute_target, side, effect['pattern'])
			await get_tree().create_timer(1.0).timeout
			tile_handler.display_base_pattern(absolute_target, side, effect['pattern'])
			
		elif effect['type'] == ActionData.TYPES.area_effect:
			tile_handler.display_area_pattern(absolute_target, side, effect['pattern'])
			await get_tree().create_timer(1.0).timeout
			tile_handler.display_base_pattern(absolute_target, side, effect['pattern'])

# TODO
# needs to be put into global file
# to eliminate multiple instances of the same code
# across different scripts
func convert_move_pattern_to_area_pattern(move_pattern: Array) -> Array:
	var area_pattern: Array = []
	
	for y in range(3):
		var row: Array = []
		for x in range(3):
			if move_pattern[y][x] == 0:
				row.append(0)
			else:
				row.append(1)
		area_pattern.append(row)
	
	return area_pattern
