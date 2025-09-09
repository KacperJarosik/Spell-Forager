extends CharacterBody2D


const SPEED = 500.0
const SPRINT_MODIFIER = 1.5
@onready var camera = $Camera2D
@onready var sfxPlayer =$SFXPlayer
@onready var stepSounds = [
	preload("res://Sounds/Night/step_grass001.ogg"),
	preload("res://Sounds/Night/step_grass002.ogg"),
	preload("res://Sounds/Night/step_grass003.ogg")
]
@export var cameraLimit = 1920
@export var stoped = false
@onready var sprite = $Sprite2D


func _ready() -> void:
	randomize()
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_bottom = 1080
	camera.limit_right = cameraLimit


func _physics_process(delta: float) -> void:
	if !stoped:
		sprite.material.set("shader_parameter/shaking", false)
		sfxPlayer.pitch_scale = 1
		var direction = Input.get_action_strength("go_right") - Input.get_action_strength("go_left")
		var speedModifier = 1
		if Input.is_action_pressed("sprint"):
			speedModifier = SPRINT_MODIFIER
			sfxPlayer.pitch_scale = SPRINT_MODIFIER
		if direction:
			velocity.x = direction * SPEED * speedModifier
			if !sfxPlayer.is_playing():
				sfxPlayer.stream = stepSounds[randi() % 3]
				sfxPlayer.play()
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED * speedModifier)	
		camera.limit_right = cameraLimit

		move_and_slide()
	else:
		sprite.material.set("shader_parameter/shaking", true)
