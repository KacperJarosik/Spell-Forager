extends Node2D

@onready var miniMap = $CanvasLayer/UiNight/HBoxContainer/Panel3/NightMap
@onready var menu = $CanvasLayer/Menu
@onready var corridorScene = preload("res://Scenes/NightScenes/corridor.tscn")
@onready var roomScene = preload("res://Scenes/NightScenes/room.tscn")

var inRoom = true
var rooms = []
var connections = []
var currentRoom: Vector2
var nextRoom: Vector2
var lastRoom: Vector2
var inFinishedRoom = true
var roomInstance: Node2D
var corridorInstance: Node2D


func _ready() -> void:
	miniMap.clicked_room.connect(_on_room_clicked)
	rooms = miniMap.rooms
	connections = miniMap.connections
	rooms[0][0] = true
	currentRoom = rooms[0][1]
	roomInstance = roomScene.instantiate()
	self.add_child(roomInstance)
	menu.z_index = 100


func _process(delta: float) -> void:
	if currentRoom != Vector2(-1, -1):
		miniMap.draw_tile(currentRoom, Color.BLUE)


func _on_room_clicked(room: Vector2):
	if inFinishedRoom:
		var isConnectedRoom = false
		var corridorSize = 0
		for connection in connections:
			if room in connection and currentRoom in connection:
				isConnectedRoom = true
				corridorSize = get_manhattan_distance(room, currentRoom)
		
		if isConnectedRoom:
			inFinishedRoom = false
			lastRoom = currentRoom
			currentRoom = Vector2(-1, -1)
			nextRoom = room
			corridorInstance = corridorScene.instantiate()
			corridorInstance.exited_corridor.connect(_on_corridor_exited)
			corridorInstance.size = int(corridorSize / 3)
			self.remove_child(roomInstance)
			self.add_child(corridorInstance)
			for room_ in rooms:
				if room_[0]:
					miniMap.draw_tile(room_[1], Color.GREEN)
				else:
					miniMap.draw_tile(room_[1], Color.WHITE)
		
		
func _on_corridor_exited(side):
	if side == 0:
		currentRoom = lastRoom
	else:
		currentRoom = nextRoom
		_on_room_complition()
	
	for room in rooms:
		if room[0] and room[1] == currentRoom:
			inFinishedRoom = true
			
	self.remove_child(corridorInstance)
	roomInstance = roomScene.instantiate()
	self.add_child(roomInstance)
		

func _on_room_complition():
	inFinishedRoom = true
	for room in rooms:
		if room[1] == currentRoom:
			room[0] = true


func get_manhattan_distance(a: Vector2, b: Vector2) -> int:
	return abs(a.x - b.x) + abs(a.y - b.y)
