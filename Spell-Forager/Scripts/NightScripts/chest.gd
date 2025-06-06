extends Node2D

signal clicked_chest()


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseMotion:
		pass
	if event is InputEventMouseButton and event.is_pressed():
		clicked_chest.emit()
