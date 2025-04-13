extends Control

const ROOM_COUNT = 6
const ROOM_MIN_SIZE = 3
const ROOM_MAX_SIZE = 3
const MAP_WIDTH = 30
const MAP_HEIGHT = 10
const TILE_SIZE = 8
const MIN_ROOM_DISTANCE = 3
const MAX_ROOM_DISTANCE = 10

var rooms = []

func _ready():
	randomize()
	generate_map()

func generate_map():
	var tries = 0
	var rooms_created = 0
	var max_tries = 1000
	
	while rooms_created < ROOM_COUNT and tries < max_tries:
		tries += 1
		var w = align_to_grid(randi_range(ROOM_MIN_SIZE, ROOM_MAX_SIZE), 3)
		var h = align_to_grid(randi_range(ROOM_MIN_SIZE, ROOM_MAX_SIZE), 3)
		w = max(w, 3) 
		h = max(h, 3)
		var x = align_to_grid(randi_range(1, MAP_WIDTH - w - 1), 3)
		var y = align_to_grid(randi_range(1, MAP_HEIGHT - h - 1), 3)

		var new_room = Rect2(x, y, w, h)

		var overlaps = false
		for room in rooms:
			if new_room.intersects(room.grow(MIN_ROOM_DISTANCE)):
				overlaps = true
				break

		if not overlaps and is_within_max_distance(new_room):
			rooms.append(new_room)
			draw_room(new_room)

			if rooms.size() > 1:
				var prev = rooms[rooms.size() - 2].get_center()
				var curr = new_room.get_center()
				connect_rooms(prev, curr)
				
			rooms_created += 1
			

func draw_room(room: Rect2):
	for x in range(int(room.position.x), int(room.position.x + room.size.x)):
		for y in range(int(room.position.y), int(room.position.y + room.size.y)):
			draw_tile(Vector2(x, y), Color.WHITE)

func draw_tile(pos: Vector2, color: Color):
	var rect = ColorRect.new()
	rect.color = color
	rect.size = Vector2(TILE_SIZE, TILE_SIZE)
	rect.position = pos * TILE_SIZE
	add_child(rect)

func connect_rooms(a: Vector2, b: Vector2):
	var x1 = int(a.x)
	var y1 = int(a.y)
	var x2 = int(b.x)
	var y2 = int(b.y)

	if randf() < 0.5:
		for x in range(min(x1, x2), max(x1, x2) + 1):
			draw_tile(Vector2(x, y1), Color.GRAY)
		for y in range(min(y1, y2), max(y1, y2) + 1):
			draw_tile(Vector2(x2, y), Color.GRAY)
	else:
		for y in range(min(y1, y2), max(y1, y2) + 1):
			draw_tile(Vector2(x1, y), Color.GRAY)
		for x in range(min(x1, x2), max(x1, x2) + 1):
			draw_tile(Vector2(x, y2), Color.GRAY)
			
			
func is_within_max_distance(new_room: Rect2) -> bool:
	if rooms.is_empty():
		return true  # pierwszy pokój zawsze ok

	var new_center = new_room.get_center()
	for room in rooms:
		var dist = room.get_center().distance_to(new_center)
		if dist <= MAX_ROOM_DISTANCE:
			return true
	return false
	
	
func align_to_grid(val: int, grid_size: int) -> int:
	return int(val / grid_size) * grid_size
