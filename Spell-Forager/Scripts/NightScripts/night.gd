extends Node2D

@onready var ui = $CanvasLayer/UiNight
@onready var miniMap = $CanvasLayer/UiNight/HBoxContainer/Panel3/MarginContainer/NightMap
@onready var menu = $CanvasLayer/Menu
@onready var canvas = $CanvasLayer
@onready var fadeRect = $CanvasLayer/FadeRect
@onready var musicPlayer = $MusicPlayer
@onready var sfxPlayer = $SFXPlayer
@onready var openChestSound = preload("res://Sounds/Night/chest_open.ogg")
@onready var closeChestSound = preload("res://Sounds/Night/chest_close.ogg")
@onready var switchRoomSound = preload("res://Sounds/Night/room_enter.ogg")
@onready var corridorScene = preload("res://Scenes/NightScenes/corridor.tscn")
@onready var roomScene = preload("res://Scenes/NightScenes/room.tscn")
@onready var mainMapScene = preload("res://Scenes/MainMapScenes/main_map.tscn")
@onready var enemyNightScene = preload("res://Scenes/NightScenes/enemy_night.tscn")
@onready var roomTileCenter = preload("res://Sprites/NightSprites/Ui/Map/5.png")
@onready var roomTileCurrent = preload("res://Sprites/NightSprites/Ui/Map/6.png")
@onready var roomTileCompleted = preload("res://Sprites/NightSprites/Ui/Map/7.png")

var inRoom = true
var rooms = []
var connections = []
var currentRoom: Vector2
var nextRoom: Vector2
var lastRoom: Vector2
var inFinishedRoom = true
var drewCurrentRoomTile = false
var roomInstance: Node2D
var corridorInstance: Node2D
var roomCenterTiles = {}


func _ready() -> void:
	ui.quit_pressed.connect(_end_night)
	ui.end_fight_pressed.connect(_on_fast_end_combat)
	ui.open_menu.connect(_on_ui_menu_open)
	miniMap.clicked_room.connect(_on_room_clicked)
	rooms = miniMap.rooms
	connections = miniMap.connections
	roomCenterTiles = miniMap.roomCenterTilesPosition
	_on_room_entered(rooms[0][1])
	_on_room_complition()
	menu.z_index = 100
	musicPlayer.play()


func _process(delta: float) -> void:
	if currentRoom != Vector2(-1, -1) and !drewCurrentRoomTile:
		roomCenterTiles[currentRoom].texture = roomTileCurrent
		drewCurrentRoomTile = true


func _on_room_clicked(room: Vector2):
	if inFinishedRoom:
		var isConnectedRoom = false
		var corridorSize = 0
		for connection in connections:
			if room in connection and currentRoom in connection and currentRoom != room:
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
			var tween := get_tree().create_tween()
			tween.tween_property(fadeRect, "color", Color(0,0,0,1), 0.8)
			play_sound(switchRoomSound)
			await tween.finished
			self.remove_child(roomInstance)
			self.add_child(corridorInstance)
			tween = get_tree().create_tween()
			tween.tween_property(fadeRect, "color", Color(0,0,0,0), 0.8)
			await tween.finished
			musicPlayer.pitch_scale = 1.2
			drewCurrentRoomTile = false
			for room_ in rooms:
				if room_[0]:
					roomCenterTiles[room_[1]].texture = roomTileCompleted
				else:
					roomCenterTiles[room_[1]].texture = roomTileCenter
		
		
func _on_corridor_exited(side):
	var tween := get_tree().create_tween()
	tween.tween_property(fadeRect, "color", Color(0,0,0,1), 0.8)
	play_sound(switchRoomSound)
	await tween.finished
	self.remove_child(corridorInstance)
	if side == 0:
		_on_room_entered(lastRoom)
	else:
		_on_room_entered(nextRoom)
		

func _on_room_complition():
	inFinishedRoom = true
	for room in rooms:
		if room[1] == currentRoom:
			room[0] = true


func _on_room_entered(room: Vector2):
	musicPlayer.pitch_scale = 1.0
	currentRoom = room
	roomInstance = roomScene.instantiate()
	roomInstance.encounter_ended.connect(_on_room_complition)
	roomInstance.chest_opened.connect(_on_chest_opened)
	for room_ in rooms:
		if currentRoom == room_[1] and room_[0]:
			inFinishedRoom = true
	if !inFinishedRoom:
		var enemy = enemyNightScene.instantiate()
		enemy.position = Vector2(1000, 800)
		roomInstance.add_child(enemy) 
	var tween := get_tree().create_tween()
	tween.tween_property(fadeRect, "color", Color(0,0,0,0), 0.8)
	self.add_child(roomInstance)


func _on_fast_end_combat():
	if has_node("Room"):
		get_node("Room")._on_end_combat()
	elif has_node("Corridor"):
		get_node("Corridor")._on_end_combat()


func get_manhattan_distance(a: Vector2, b: Vector2) -> int:
	return abs(a.x - b.x) + abs(a.y - b.y)


func _end_night():
	get_tree().change_scene_to_packed(mainMapScene)


func _on_chest_opened(loot):
	var chestLootInstance = preload("res://Scenes/NightScenes/chest_loot.tscn").instantiate()
	play_sound(openChestSound)
	chestLootInstance.mouse_filter = Control.MOUSE_FILTER_IGNORE
	canvas.add_child(chestLootInstance)
	await get_tree().create_timer(2).timeout
	_on_chest_closed(chestLootInstance)


func _on_chest_closed(lootInstance):
	canvas.remove_child(lootInstance)
	play_sound(closeChestSound)


func play_sound(sound):
	sfxPlayer.stream = sound
	sfxPlayer.play()


func _on_ui_menu_open(page: String):
	menu.lastOpenPage = page
	menu.open_close_book()
