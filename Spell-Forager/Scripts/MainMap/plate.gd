#extends Node2D
#
#var player_in_area = false
#var NoteScene = preload("")
#var note_instance: Node = null
#
#func _process(delta: float) -> void:
	#if player_in_area:
		#var shader = load("uid://x1auik81dfgm") as Shader
		#if shader != null:
			#var shader_material = ShaderMaterial.new()
			#shader_material.shader = shader
			#$AnimatedSprite2D.material = shader_material
#
		#if Input.is_action_just_pressed("Interaction"):
			#$AnimatedSprite2D.material = null
			#show_note()
#
#func show_note():
	#if note_instance == null:
		#note_instance = NoteScene.instantiate()
		#get_tree().get_root().add_child(note_instance)
	#note_instance.show_note()
#
#func _on_pickable_area_body_entered(body: Node2D) -> void:
	#if body.has_method("player"):
		#player_in_area = true
#
#func _on_pickable_area_body_exited(body: Node2D) -> void:
	#if body.has_method("player"):
		#player_in_area = false
		#$AnimatedSprite2D.material = null
