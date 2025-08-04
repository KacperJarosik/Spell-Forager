extends Node2D

@onready var player_instance = preload("res://Scenes/NightScenes/player_night.tscn").instantiate()

@onready var right_wall = $RightWall

@export var corridor_length = 2

signal exited_corridor(side: int)

const PLAYER_START_POSITION = Vector2(400, 800)
const PLAYER_CAMERA_LIMIT = 1920
const LEFT_EXIT_OFFSET = 100
const RIGHT_EXIT_OFFSET = 100

func _ready() -> void:
	_setup_player()
	_update_right_wall()

func _setup_player():
	player_instance.cameraLimit = PLAYER_CAMERA_LIMIT * corridor_length
	player_instance.position = PLAYER_START_POSITION
	add_child(player_instance)

func _update_right_wall():
	var shape = right_wall.get_node("CollisionShape2D").shape
	if shape is SegmentShape2D:
		shape.a = Vector2(corridor_length * PLAYER_CAMERA_LIMIT, 0)
		shape.b = Vector2(corridor_length * PLAYER_CAMERA_LIMIT, 1080)

func _process(delta: float) -> void:
	_check_exit_conditions()

func _check_exit_conditions():
	if Input.is_action_just_pressed("ui_accept"):
		if player_instance.position.x < LEFT_EXIT_OFFSET:
			exited_corridor.emit(0)
		elif player_instance.position.x > (corridor_length * PLAYER_CAMERA_LIMIT - RIGHT_EXIT_OFFSET):
			exited_corridor.emit(1)

func _on_end_combat():
	pass
