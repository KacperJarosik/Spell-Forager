extends Node2D

@onready var rightWall = $RightWall
@export var size = 2

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	move_right_wall(size)
	
	
func move_right_wall(corridorSize: int):
	var shape = rightWall.get_node("CollisionShape2D").shape
	if shape is SegmentShape2D:
		shape.a = Vector2(corridorSize * 1920, 0)
		shape.b = Vector2(corridorSize * 1920, 1080)
