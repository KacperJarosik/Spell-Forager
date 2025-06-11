extends Node2D

var state = "default"
var player_in_area = false
var player_in_area_activation2 = false
var player_in_area_activation1 = false
var shader_material: ShaderMaterial = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("default")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Jeśli gracz znajduje się w obszarze, włącz odpowiednią animację
	if player_in_area:
		$AnimatedSprite2D.play("activation_full")
	elif player_in_area_activation2:
		$AnimatedSprite2D.play("activation2")
	elif player_in_area_activation1:
		$AnimatedSprite2D.play("activation1")
	else:
		$AnimatedSprite2D.play("default")
		


func _on_pickable_area_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = true


func _on_pickable_area_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area = false


func _on_activate_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area_activation2 = true


func _on_activate_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area_activation2 = false


func _on_activate_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area_activation1 = true


func _on_activate_1_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_area_activation1 = false
