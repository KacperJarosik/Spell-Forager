extends CharacterBody2D


const SPEED = 500.0
const SPRINT_MODIFIER = 1.5
@onready var camera = $Camera2D
@export var cameraLimit = 1920

func _ready() -> void:
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_bottom = 1080
	camera.limit_right = cameraLimit

func _physics_process(delta: float) -> void:
	var direction = Input.get_action_strength("go_right") - Input.get_action_strength("go_left")
	var speedModifier = 1
	if Input.is_action_pressed("sprint"):
		speedModifier = SPRINT_MODIFIER
	if direction:
		velocity.x = direction * SPEED * speedModifier
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * speedModifier)
		
	camera.limit_right = cameraLimit

	move_and_slide()
