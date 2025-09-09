extends CharacterBody2D

@export var speed = 100.0
@export var stoped = false
@onready var detectionArea = $Area2D
@onready var player = null
var direction = Vector2(1, 0)

signal encounter()


func _ready() -> void:
	randomize()


func _physics_process(delta: float) -> void:
	if !stoped:
		if player != null:
			var direction = (player.global_position - global_position).normalized()
			velocity = direction * speed
			move_and_slide()
		else:
			velocity = direction * speed
			move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "PlayerNight":
		player = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		player = null


func _on_timer_timeout() -> void:
	if player == null:
		direction = Vector2(randi_range(-1, 1), 0)


func _on_encounter_body_entered(body: Node2D) -> void:
	if body == player:
		encounter.emit()
