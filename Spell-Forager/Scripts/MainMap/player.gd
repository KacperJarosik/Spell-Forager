extends CharacterBody2D


const SPEED = 150

func _physics_process(delta: float) -> void:
	plaeyer_movement(delta)
	
func plaeyer_movement(delta):
	if Input.is_action_pressed("ui_right"):
		velocity.x = SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_down"):
		velocity.x = 0
		velocity.y = SPEED
	elif Input.is_action_pressed("ui_up"):
		velocity.x = 0
		velocity.y = -SPEED
	else:
		velocity.x = 0
		velocity.y = 0
		
	move_and_slide()
