extends Node2D

var state = "state0" # state0, state1, state2
var player_in_area = false
var beetroot = preload("uid://o6gy1xc7rjx4")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	match randi() % 3:
		0: state = "state0"
		1: state = "state1"
		2: state = "state2"
	if state == "state0":
		$growth_timer.start()
	elif state == "state1":
		$growth_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if state == "state0":
		$AnimatedSprite2D.play("state0")
	elif state == "state1":
		$AnimatedSprite2D.play("state1")
	elif state == "state2":
		$AnimatedSprite2D.play("state2")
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
				drop_beetroot()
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
	elif state == "state1":
		state = "state2"
		
func drop_beetroot():
	var beetroot_instance = beetroot.instantiate()
	beetroot_instance.global_position = $Marker2D.global_position
	get_parent().add_child(beetroot_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
