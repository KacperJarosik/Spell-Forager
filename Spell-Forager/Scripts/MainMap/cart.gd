extends Node2D

var player_in_area = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_in_area:
		# Załaduj shader po UID
		var shader = load("uid://x1auik81dfgm") as Shader
		if shader != null:
			var shader_material = ShaderMaterial.new()
			shader_material.shader = shader
			$AnimatedSprite2D.material = shader_material

		if Input.is_action_just_pressed("Interaction"):
			$AnimatedSprite2D.material = null  # Usuń efekt shaderowy
			# WYŚWIETL SCENĘ - przekierowanie do sceny craftingu
			get_tree().change_scene_to_file("res://Scenes/MainMapScenes/test_wagon.tscn")
				
func _on_pickable_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = true
		

func _on_pickable_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = false
		$AnimatedSprite2D.material = null  # Usuń efekt shaderowy
		
