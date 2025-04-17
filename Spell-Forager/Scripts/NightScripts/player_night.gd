extends CharacterBody2D


const SPEED = 500.0
@onready var camera = $Camera2D
@export var cameraLimit = 1920

func _ready() -> void:
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_bottom = 1080
	camera.limit_right = cameraLimit

func _physics_process(delta: float) -> void:
	var direction = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	camera.limit_right = cameraLimit

	move_and_slide()
