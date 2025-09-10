extends Node2D

@onready var chestOpenedSprite = preload("res://Sprites/NightSprites/Chest/chest_open_1.png")
@onready var sprite2D = $Sprite2D

signal clicked_chest()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseMotion:
		pass
	if event is InputEventMouseButton and event.is_pressed():
		sprite2D.texture = chestOpenedSprite
		sprite2D.material = null
		clicked_chest.emit()
