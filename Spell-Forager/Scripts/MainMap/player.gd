extends CharacterBody2D

@onready var dust_effect_scene: PackedScene = preload("res://Scenes/MainMapScenes/effects/dust_effects.tscn")
@onready var splash_effect_scene: PackedScene = preload("res://Scenes/MainMapScenes/effects/splash_effect.tscn")

# === Audio refs ===
@onready var dirt_step: AudioStreamPlayer2D = $sounds/dirt_step
@onready var grass_step: AudioStreamPlayer2D = $sounds/grass_step
@onready var stone_step: AudioStreamPlayer2D = $sounds/stone_step
@onready var wood_step: AudioStreamPlayer2D = $sounds/wood_step
@onready var sand_step: AudioStreamPlayer2D = $sounds/sand_step
@onready var water_step: AudioStreamPlayer2D = $sounds/water_step

# === TileMap warstwy ===
@onready var tilemaps := [
	$"../Tile Layers/decorations",
	$"../Tile Layers/stone_tiles",
	$"../Tile Layers/cliffs",
	$"../Tile Layers/water-dirt",
	$"../Tile Layers/Grass",
	$"../Tile Layers/Background",
	$"../Tile Layers/crossable_water",
	$"../Tile Layers/mud"
]

# === Ruch ===
const SPEED = 80
var current_direction: String = "none"
var step_timer := 0.0
const STEP_INTERVAL := 0.3

func _ready() -> void:
	$AnimatedSprite2D.play("idle_front")

func _physics_process(delta: float) -> void:
	handle_movement()
	handle_step_sounds(delta)
	move_and_slide()

func handle_movement() -> void:
	var input_vector = Vector2.ZERO

	if Input.is_action_pressed("go_right"):
		input_vector.x += 1
	if Input.is_action_pressed("go_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("go_down"):
		input_vector.y += 1
	if Input.is_action_pressed("go_up"):
		input_vector.y -= 1

	input_vector = input_vector.normalized()
	velocity = input_vector * SPEED

	# Ustal kierunek
	if input_vector != Vector2.ZERO:
		# Jeśli idziemy w prawo lub lewo — nawet po skosie — ustaw animację "right"/"left"
		if input_vector.x != 0:
			current_direction = "right" if input_vector.x > 0 else "left"
		else:
			current_direction = "down" if input_vector.y > 0 else "up"
		play_animation(1)
	else:
		play_animation(0)

func play_animation(movement: int) -> void:
	var animation = $AnimatedSprite2D
	match current_direction:
		"right":
			animation.flip_h = false
			animation.play("walk_side" if movement == 1 else "idle_side")
		"left":
			animation.flip_h = true
			animation.play("walk_side" if movement == 1 else "idle_side")
		"down":
			animation.flip_h = false
			animation.play("walk_front" if movement == 1 else "idle_front")
		"up":
			animation.flip_h = false
			animation.play("walk_back" if movement == 1 else "idle_back")

func handle_step_sounds(delta: float) -> void:
	if velocity.length() > 0:
		step_timer -= delta
		if step_timer <= 0:
			play_step_sound()
			step_timer = STEP_INTERVAL
	else:
		step_timer = 0.0

func play_step_sound() -> void:
	match get_surface_type():
		"wood": 
			wood_step.play()
			spawn_dust()
		"stone": 
			stone_step.play()
			spawn_dust()
		"sand": 
			sand_step.play()
			spawn_dust()
		"grass": 
			grass_step.play()
			spawn_dust()
		"water": 
			water_step.play()
			spawn_splash()
		_: # default
			dirt_step.play()  
			spawn_dust()

func get_surface_type() -> String:
	var world_pos = global_position

	for tilemap in tilemaps:
		var map_pos = tilemap.local_to_map(tilemap.to_local(world_pos))
		var tile_data = tilemap.get_cell_tile_data(map_pos)
		if tile_data:
			if tile_data.get_custom_data("wood"): return "wood"
			elif tile_data.get_custom_data("stone"): return "stone"
			elif tile_data.get_custom_data("dirt"): return "dirt"
			elif tile_data.get_custom_data("sand"): return "sand"
			elif tile_data.get_custom_data("grass"): return "grass"
			elif tile_data.get_custom_data("water"): return "water"

	return "dirt"  # fallback


func spawn_dust():
	var dust = dust_effect_scene.instantiate()
	get_parent().add_child(dust)
	dust.global_position = global_position
	dust.emitting = true

func spawn_splash():
	var splash = splash_effect_scene.instantiate()
	get_parent().add_child(splash)
	splash.global_position = global_position
	splash.emitting = true


func player():
	pass
