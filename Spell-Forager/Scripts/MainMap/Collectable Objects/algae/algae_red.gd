extends Node2D

var state = "state0" # state0, state1, state2
var player_in_area = false
var algae = preload("uid://g44mueb2mfkt")
var bottle = preload("uid://27csx03c7bbg")
var can = preload("uid://d4f666m5nk3vh")
var fish1 = preload("uid://dr2f0s3b5wp45")
var fish2 = preload("uid://bsa53gqhpbshc")
var fish3 = preload("uid://cpvsl05kxfg7u")
var fish4 = preload("uid://cnme3b0m144bk")
var shoe = preload("uid://df0c6u5x2xk8")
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
	if state == "state0":
		$AnimatedSprite2D.play("state0")
	elif state == "state1":
		$AnimatedSprite2D.play("state1")
		if player_in_area:
			# Załaduj shader po UID
			var shader = load("uid://x1auik81dfgm") as Shader
			if shader != null:
				var shader_material = ShaderMaterial.new()
				shader_material.shader = shader
				$AnimatedSprite2D.material = shader_material

			if Input.is_action_just_pressed("Interaction"):
				randomize()
				$Pickup_sound.pitch_scale = randf_range(0.8, 1.2)
				$Pickup_sound.play()
				state = "state0"
				match randi() % 8:
					0: drop_algae()
					1: drop_bottle()
					2: drop_can()
					3: drop_fish1()
					4: drop_fish2()
					5: drop_fish3()
					6: drop_fish4()
					7: drop_shoe()
					
				$AnimatedSprite2D.material = null  # Usuń efekt shaderowy
				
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
		
func drop_algae():
	var algae_instance = algae.instantiate()
	algae_instance.global_position = $Marker2D.global_position
	get_parent().add_child(algae_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_can():
	var can_instance = can.instantiate()
	can_instance.global_position = $Marker2D.global_position
	get_parent().add_child(can_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_bottle():
	var bottle_instance = bottle.instantiate()
	bottle_instance.global_position = $Marker2D.global_position
	get_parent().add_child(bottle_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_fish1():
	var fish1_instance = fish1.instantiate()
	fish1_instance.global_position = $Marker2D.global_position
	get_parent().add_child(fish1_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_fish2():
	var fish2_instance = fish2.instantiate()
	fish2_instance.global_position = $Marker2D.global_position
	get_parent().add_child(fish2_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()

func drop_fish3():
	var fish3_instance = fish3.instantiate()
	fish3_instance.global_position = $Marker2D.global_position
	get_parent().add_child(fish3_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_fish4():
	var fish4_instance = fish4.instantiate()
	fish4_instance.global_position = $Marker2D.global_position
	get_parent().add_child(fish4_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
func drop_shoe():
	var shoe_instance = shoe.instantiate()
	shoe_instance.global_position = $Marker2D.global_position
	get_parent().add_child(shoe_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
