extends CharacterBody2D


const SPEED = 185
var current_direction = "none"

func _ready() -> void:
	$AnimatedSprite2D.play("idle_front")
func _physics_process(delta: float) -> void:
	player_movement(delta)
	
func player_movement(delta):
	if Input.is_action_pressed("go_right") and Input.is_action_pressed("go_up"):
		current_direction = "right"
		play_animation(1)
		velocity.x = sin(45)*SPEED
		velocity.y = -sin(45)*SPEED
	elif Input.is_action_pressed("go_left") and Input.is_action_pressed("go_up"):
		current_direction = "left"
		play_animation(1)
		velocity.x = -sin(45)*SPEED
		velocity.y = -sin(45)*SPEED
	elif Input.is_action_pressed("go_left") and Input.is_action_pressed("go_down"):
		current_direction = "left"
		play_animation(1)
		velocity.x = -sin(45)*SPEED
		velocity.y = sin(45)*SPEED
	elif Input.is_action_pressed("go_right") and Input.is_action_pressed("go_down"):
		current_direction = "right"
		play_animation(1)
		velocity.x = sin(45)*SPEED
		velocity.y = sin(45)*SPEED
	elif Input.is_action_pressed("go_right"):
		current_direction = "right"
		play_animation(1)
		velocity.x = SPEED
		velocity.y = 0
	elif Input.is_action_pressed("go_left"):
		current_direction = "left"
		play_animation(1)
		velocity.x = -SPEED
		velocity.y = 0
	elif Input.is_action_pressed("go_up"):
		current_direction = "up"
		play_animation(1)
		velocity.x = 0
		velocity.y = -SPEED
	elif Input.is_action_pressed("go_down"):
		current_direction = "down"
		play_animation(1)
		velocity.x = 0
		velocity.y = SPEED
	else:
		play_animation(0)
		velocity.x = 0
		velocity.y = 0
		
	move_and_slide()

func play_animation(movement):
	var dir = current_direction
	var animation = $AnimatedSprite2D
	if dir == "right":
		animation.flip_h = false
		if movement == 1:
			animation.play("walk_side")
		elif movement == 0:
			animation.play("idle_side")
	elif dir == "left":
		animation.flip_h = true
		if movement == 1:
			animation.play("walk_side")
		elif movement == 0:
			animation.play("idle_side")
	elif dir == "down":
		animation.flip_h = false
		if movement == 1:
			animation.play("walk_front")
		elif movement == 0:
			animation.play("idle_front")
	elif dir == "up":
		animation.flip_h = false
		if movement == 1:
			animation.play("walk_back")
		elif movement == 0:
			animation.play("idle_back")

func player():
	pass
