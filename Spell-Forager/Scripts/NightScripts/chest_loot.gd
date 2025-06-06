extends Control

@onready var animatedSprite = $AnimatedSprite2D


func _ready() -> void:
		animatedSprite.play("appear")
