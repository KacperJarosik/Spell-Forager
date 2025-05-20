extends Node2D

@onready var playerInstance = preload("res://Scenes/NightScenes/player_night.tscn").instantiate()

@onready var rightWall = $RightWall
@export var size = 2

signal exited_corridor(side: int)


func _ready() -> void:
	playerInstance.cameraLimit = 1920 * size
	playerInstance.position = Vector2(400, 800)
	self.add_child(playerInstance)


func _process(delta: float) -> void:
	move_right_wall(size)
	if Input.is_action_just_pressed("space"):
		if playerInstance.position.x < 100:
			exited_corridor.emit(0)
		elif playerInstance.position.x > 1920 * size - 100:
			exited_corridor.emit(1)
	
	
func move_right_wall(corridorSize: int):
	var shape = rightWall.get_node("CollisionShape2D").shape
	if shape is SegmentShape2D:
		shape.a = Vector2(corridorSize * 1920, 0)
		shape.b = Vector2(corridorSize * 1920, 1080)


func _on_end_combat():
	pass
