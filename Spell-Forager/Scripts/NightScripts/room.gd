extends Node2D

@onready var playerInstance = preload("res://Scenes/NightScenes/player_night.tscn").instantiate()

func _ready() -> void:
	playerInstance.cameraLimit = 1920
	playerInstance.position = Vector2(400, 800)
	self.add_child(playerInstance)
