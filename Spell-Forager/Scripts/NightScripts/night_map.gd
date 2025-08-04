extends Control

@onready var corridor_tile = preload("res://Sprites/NightSprites/Ui/Map/25.png")

@onready var room_tile_lt = preload("res://Sprites/NightSprites/Ui/Map/28.png")
@onready var room_tile_t  = preload("res://Sprites/NightSprites/Ui/Map/29.png")
@onready var room_tile_rt = preload("res://Sprites/NightSprites/Ui/Map/30.png")
@onready var room_tile_r  = preload("res://Sprites/NightSprites/Ui/Map/31.png")
@onready var room_tile_rb = preload("res://Sprites/NightSprites/Ui/Map/32.png")
@onready var room_tile_b  = preload("res://Sprites/NightSprites/Ui/Map/33.png")
@onready var room_tile_lb = preload("res://Sprites/NightSprites/Ui/Map/34.png")
@onready var room_tile_l  = preload("res://Sprites/NightSprites/Ui/Map/27.png")
@onready var room_tile_c  = preload("res://Sprites/NightSprites/Ui/Map/5.png")

const TILE_SIZE = 12

const ROOM_SIZE  = Vector2(3, 3)
const ROOM_COUNT = 8

const MAP_WIDTH  = 80
const MAP_HEIGHT = 12

@export var room_centers           = []
@export var room_center_tile_nodes = {}
@export var room_connections       = []
@export var room_states            = []

signal clicked_room(room: Vector2)

var room_tiles = []
var tile_map  := {}

func _ready():
	randomize()
	generate_room_tiles()
	generate_room_positions()
	generate_room_connections()
	render_map()
	center_map_on_parent()
	initialize_room_states()
	validate_room_connections()
	
func generate_room_tiles():
	room_tiles = [
		[room_tile_lt, room_tile_t, room_tile_rt],
		[room_tile_l, room_tile_c, room_tile_r],
		[room_tile_lb, room_tile_b, room_tile_rb]
	]

func generate_room_positions():
	room_centers.clear()

	var attempts = 0
	var max_attempts = 3000

	var start_x = align_grid(randi_range(3, 6), 3)
	var start_y = align_grid(randi_range(3, 6), 3)
	var start_pos = Vector2(start_x, start_y)
	room_centers.append(start_pos)

	while room_centers.size() < ROOM_COUNT and attempts < max_attempts:
		attempts += 1

		var x = align_grid(randi_range(1, MAP_WIDTH - 2), 3)
		var y = align_grid(randi_range(1, MAP_HEIGHT - 2), 3)
		var pos = Vector2(x, y)

		var is_valid = true
		for existing in room_centers:
			var dist = existing.distance_to(pos)
			if dist < 4 or dist > 24:
				is_valid = false
				break

		if not is_valid and not room_centers.is_empty():
			continue

		room_centers.append(pos)
	
	if room_centers.size() < ROOM_COUNT:
		print("unable to generate rooms")

func generate_room_connections():
	room_connections.clear()
	var unvisited = room_centers.duplicate()
	var visited = [unvisited.pop_front()]

	while not unvisited.is_empty():
		var nearest_pair = null
		var nearest_dist = INF

		var next_room

		for from_room in visited:
			for to_room in unvisited:
				var dist = from_room.distance_to(to_room)
				if dist < nearest_dist:
					nearest_dist = dist
					nearest_pair = [from_room, to_room]
					next_room = to_room

		visited.append(next_room)
		unvisited.erase(next_room)
		room_connections.append(nearest_pair)

func render_map():
	for connection in room_connections:
		draw_corridor(connection[0], connection[1])

	for center in room_centers:
		draw_room(center)

func draw_room(center: Vector2):
	for offset_x in range(-1, 2):
		for offset_y in range(-1, 2):

			var tile_position = center + Vector2(offset_x, offset_y)
			var texture = room_tiles[offset_y + 1][offset_x + 1]
			var tile_node = draw_tile(tile_position, texture)

			tile_map[center] = true

			if offset_x == 0 and offset_y == 0:
				room_center_tile_nodes[tile_position] = tile_node

func draw_corridor(from: Vector2, to: Vector2):
	var start = from.floor()
	var end = to.floor()
	var horizontal_target = Vector2(end.x, start.y)

	draw_horizontal_corridor(start, horizontal_target)
	draw_vertical_corridor(horizontal_target, end)

func draw_horizontal_corridor(start: Vector2, end: Vector2):
	for x in range(min(start.x, end.x), max(start.x, end.x) + 1):
		var position = Vector2(x, start.y)
		tile_map[position] = true

		if is_tile_within_any_room(position):
			continue

		draw_tile(position, corridor_tile)

func draw_vertical_corridor(start: Vector2, end: Vector2):
	for y in range(min(start.y, end.y), max(start.y, end.y) + 1):
		var position = Vector2(end.x, y)
		tile_map[position] = true

		if is_tile_within_any_room(position):
			continue

		draw_tile(position, corridor_tile)

func is_tile_within_any_room(position: Vector2):
	for room_center in room_centers:
		var room_bounds = Rect2(room_center - Vector2.ONE, Vector2(3, 3))
		if room_bounds.has_point(position):
			return true
	return false

func draw_tile(pos: Vector2, texture: Texture2D):
	var tile = TextureRect.new()
	tile.texture = texture
	tile.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tile.custom_minimum_size = Vector2(TILE_SIZE, TILE_SIZE)
	tile.position = pos * TILE_SIZE
	tile.mouse_filter = Control.MOUSE_FILTER_STOP

	tile.connect("gui_input", Callable(self, "_on_tile_clicked").bind(pos))
	
	add_child(tile)
	return tile
	
func _on_tile_clicked(event: InputEvent, tile_pos: Vector2):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		for room in room_states:
			if tile_pos.distance_to(room[1]) <= 1.5:
				clicked_room.emit(room[1])
	
func align_grid(value: int, grid_size: int) -> int:
	return int(value / grid_size) * grid_size

func get_map_center() -> Vector2:
	if room_centers.is_empty():
		return Vector2.ZERO

	var min_x = room_centers[0].x
	var max_x = room_centers[0].x
	var min_y = room_centers[0].y
	var max_y = room_centers[0].y

	for center in room_centers:
		min_x = min(min_x, center.x)
		max_x = max(max_x, center.x)
		min_y = min(min_y, center.y)
		max_y = max(max_y, center.y)

	return Vector2((min_x + max_x) / 2, (min_y + max_y) / 2)

func center_map_on_parent():
	var map_center = get_map_center()
	position = get_parent().get_minimum_size() / 2 - map_center * TILE_SIZE
	
func initialize_room_states():
	for room in room_centers:
		room_states.append([false, room])

func validate_room_connections():
	for center in room_centers:
		var visited := {}
		execute_flood_fill(center, center, visited)

func execute_flood_fill(origin: Vector2, current: Vector2, visited: Dictionary):
	if visited.has(current) or not tile_map.has(current):
		return

	visited[current] = true
	if origin != current and current in room_centers:
		if [origin, current] in room_connections:
			return

		room_connections.append([origin, current])
		return
	
	for offset in [Vector2.RIGHT, Vector2.LEFT, Vector2.DOWN, Vector2.UP]:
		execute_flood_fill(origin, current + offset, visited)
