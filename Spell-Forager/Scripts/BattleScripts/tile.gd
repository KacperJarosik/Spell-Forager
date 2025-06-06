class_name Tile
extends Node

var side : EntityData.SIDE
var side_position : Vector2i

var entity : Entity

var projectile_sprite : Sprite2D
var area_sprite 	  : Sprite2D
var movement_sprite   : Sprite2D
var base_sprite 	  : Sprite2D

func _ready() -> void:
	projectile_sprite = $TileProjectileSprite
	area_sprite 	  = $TileAreaSprite
	movement_sprite   = $TileMovementSprite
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
	entity.queue_free()
	entity = null

func show_base_sprite() -> void:
	_show_only_sprite(base_sprite)

func show_projectile_sprite() -> void:
	_show_only_sprite(projectile_sprite)

func show_area_sprite() -> void:
	_show_only_sprite(area_sprite)

func show_movement_sprite() -> void:
	_show_only_sprite(movement_sprite)
	
func _show_only_sprite(sprite_to_show : Sprite2D) -> void:
	projectile_sprite.visible = false
	area_sprite.visible = false
	movement_sprite.visible = false
	base_sprite.visible = false
	
	sprite_to_show.visible = true

func rotate_base_sprite(degrees : int) -> void:
	base_sprite.rotation_degrees += degrees

func rotate_projectile_sprite(degrees : int) -> void:
	projectile_sprite.rotation_degrees += degrees

func rotate_area_sprite(degrees : int) -> void:
	area_sprite.rotation_degrees += degrees

func rotate_movement_sprite(degrees : int) -> void:
	movement_sprite.rotation_degrees += degrees
