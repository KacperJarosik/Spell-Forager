extends Control

@onready var roomTileLT = preload("res://Sprites/NightSprites/Ui/Map/28.png")
@onready var roomTileT = preload("res://Sprites/NightSprites/Ui/Map/29.png")
@onready var roomTileRT = preload("res://Sprites/NightSprites/Ui/Map/30.png")
@onready var roomTileR = preload("res://Sprites/NightSprites/Ui/Map/31.png")
@onready var roomTileRB = preload("res://Sprites/NightSprites/Ui/Map/32.png")
@onready var roomTileB = preload("res://Sprites/NightSprites/Ui/Map/33.png")
@onready var roomTileLB = preload("res://Sprites/NightSprites/Ui/Map/34.png")
@onready var roomTileL = preload("res://Sprites/NightSprites/Ui/Map/27.png")
@onready var roomTileC = preload("res://Sprites/NightSprites/Ui/Map/5.png")
@onready var corridorTile = preload("res://Sprites/NightSprites/Ui/Map/25.png")

var roomTiles = []

const TILE_SIZE = 12
const ROOM_SIZE = Vector2(3, 3)
const ROOM_COUNT = 8
const MAP_WIDTH = 80
const MAP_HEIGHT = 12

@export var room_centers = []
@export var roomCenterTilesPosition = {}
@export var connections = []
@export var rooms = []

signal clicked_room(room: Vector2)

var tile_map := {}

func _ready():
	randomize()
	fillRoomTiles()
	generate_rooms()
	connect_rooms()
	draw_map()
	center_map_on_screen()
	set_rooms_var()
	validate_room_connections()
	
	
func fillRoomTiles():
	roomTiles = [
		[roomTileLT, roomTileT, roomTileRT],
		[roomTileL, roomTileC, roomTileR],
		[roomTileLB, roomTileB, roomTileRB]
	]


func generate_rooms():
	room_centers.clear()
	var tries = 0
	var max_tries = 3000
	
	var start_x = align_to_grid(randi_range(3, 6), 3)
	var start_y = align_to_grid(randi_range(3, 6), 3)
	var start_pos = Vector2(start_x, start_y)
	room_centers.append(start_pos)
	
	while room_centers.size() < ROOM_COUNT and tries < max_tries:
		tries += 1
		var x = align_to_grid(randi_range(1, MAP_WIDTH - 2), 3)
		var y = align_to_grid(randi_range(1, MAP_HEIGHT - 2), 3)
		var pos = Vector2(x, y)

		var is_valid = true

		for existing in room_centers:
			var dist = existing.distance_to(pos)
			if dist < 4 or dist > 24:
				is_valid = false
				break

		if room_centers.is_empty():
			# pierwszy pokój zawsze OK
			is_valid = true

		if is_valid:
			room_centers.append(pos)
	
	if room_centers.size() < ROOM_COUNT:
		print("⚠️ Nie udało się wygenerować wszystkich pokojów.")


func connect_rooms():
	connections.clear()
	var unvisited = room_centers.duplicate()
	var visited = [unvisited.pop_front()]

	while not unvisited.is_empty():
		var nearest_pair = null
		var nearest_dist = INF
		var to_add = null

		for v in visited:
			for u in unvisited:
				var dist = v.distance_to(u)
				if dist < nearest_dist:
					nearest_dist = dist
					nearest_pair = [v, u]
					to_add = u

		visited.append(to_add)
		unvisited.erase(to_add)
		connections.append(nearest_pair)


func draw_map():
	for pair in connections:
		draw_corridor(pair[0], pair[1])
	
	for center in room_centers:
		draw_room(center, Color.WHITE)


func draw_room(center: Vector2, color: Color):
	for x in range(-1, 2):
		for y in range(-1, 2):
			var tile = draw_tile(center + Vector2(x, y), roomTiles[y + 1][x + 1])
			tile_map[center] = true
			if x == 0 and y == 0:
				roomCenterTilesPosition[center + Vector2(x, y)] = tile


func draw_corridor(from: Vector2, to: Vector2):
	var start = from.floor()
	var end = to.floor()

	# najpierw w poziomie, potem w pionie
	var intermediate = Vector2(end.x, start.y)
	var iterator = 0

	for x in range(min(start.x, intermediate.x), max(start.x, intermediate.x) + 1):
		tile_map[Vector2(x, start.y)] = true
		if check_if_corridor_in_room(Vector2(x, start.y)):
			continue
		draw_tile(Vector2(x, start.y), corridorTile)
	for y in range(min(intermediate.y, end.y), max(intermediate.y, end.y) + 1):
		tile_map[Vector2(end.x, y)] = true
		if check_if_corridor_in_room(Vector2(end.x, y)):
			continue
		draw_tile(Vector2(end.x, y), corridorTile)
		
		
func check_if_corridor_in_room(position: Vector2):
	for roomCenter in room_centers:
		if position.x >= roomCenter.x - 1 and position.x <= roomCenter.x + 1 and position.y >= roomCenter.y - 1 and position.y <= roomCenter.y + 1:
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
		for room in rooms:
			if tile_pos.distance_to(room[1]) <= 1.5:
				clicked_room.emit(room[1])
	

func align_to_grid(val: int, grid_size: int) -> int:
	return int(val / grid_size) * grid_size


func get_map_center() -> Vector2:
	var min_x = INF
	var min_y = INF
	var max_x = -INF
	var max_y = -INF

	for room in room_centers:
		min_x = min(min_x, room.x)
		min_y = min(min_y, room.y)
		max_x = max(max_x, room.x)
		max_y = max(max_y, room.y)

	var center_x = (min_x + max_x) / 2
	var center_y = (min_y + max_y) / 2
	return Vector2(center_x, center_y)


func center_map_on_screen():
	var center = get_map_center()
	var parent_size = get_parent().get_minimum_size()
	var parent_center = parent_size / 2
	self.position = parent_center - center * TILE_SIZE
	
	
func set_rooms_var():
	for room in room_centers:
		var temp = []
		temp.append(false)
		temp.append(room)
		rooms.append(temp)


func flood_fill(start: Vector2, current: Vector2, visited: Dictionary):
	if visited.has(current) or not tile_map.has(current):
		return
	visited[current] = true
	if current in room_centers and start != current:
		if [start, current] in connections:
			return
		connections.append([start, current])
		return
	
	var directions = [
		Vector2(1, 0), Vector2(-1, 0),
		Vector2(0, 1), Vector2(0, -1)
	]
	
	for dir in directions:
		var next = current + dir
		flood_fill(start, next, visited)


func validate_room_connections():
	for center in room_centers:
		var visited := {}
		flood_fill(center, center, visited)
