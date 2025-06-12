extends Node2D

var state = "state0" # state0, state1, state2
var player_in_area = false
var stick = preload("uid://c7faaslvyqkxm")
var snow_leaf = preload("uid://dsybvm1rolywu")
var snowball = preload("uid://b2d8kkjb2e1lm")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	match randi() % 2:
		0: state = "state0"
		1: state = "state1"
	if state == "state0":
		$growth_timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match state:
		"state0":
			$AnimatedSprite2D.play("state0")
		"state1":
			$AnimatedSprite2D.play("state1")

			if player_in_area:
				var shader = load("uid://x1auik81dfgm") as Shader
				if shader:
					var shader_material = ShaderMaterial.new()
					shader_material.shader = shader
					$AnimatedSprite2D.material = shader_material

				if Input.is_action_just_pressed("Interaction"):
					randomize()
					$Pickup_sound.pitch_scale = randf_range(0.8, 1.2)
					$Pickup_sound.play()
					state = "state0"

					match randi() % 3:
						0: drop_stick()
						1: drop_snow_leaf()
						2: drop_snowball()

					$AnimatedSprite2D.material = null

				
func _on_pickable_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = true


func _on_pickable_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = false
		$AnimatedSprite2D.material = null  # Usuń efekt shaderowy
		

func _on_growth_timer_timeout() -> void:
	if state == "state0":
		state = "state1"
		
func drop_stick():
	var stick_instance = stick.instantiate()
	stick_instance.global_position = $Marker2D.global_position
	get_parent().add_child(stick_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_snow_leaf():
	var snow_leaf_instance = snow_leaf.instantiate()
	snow_leaf_instance.global_position = $Marker2D.global_position
	get_parent().add_child(snow_leaf_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_snowball():
	var snowball_instance = snowball.instantiate()
	snowball_instance.global_position = $Marker2D.global_position
	get_parent().add_child(snowball_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
