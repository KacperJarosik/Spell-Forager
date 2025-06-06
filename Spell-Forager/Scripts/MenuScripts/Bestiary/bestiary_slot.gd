extends Control

signal slot_clicked(id: int)
var mouseOn = false
@export var slotId: int

func _ready() -> void:
	set_focus_mode(Control.FOCUS_ALL)
	set_process_input(true)
	

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and slotId != null:
		slot_clicked.emit(slotId)


func _on_mouse_entered() -> void:
	mouseOn = true


func _on_mouse_exited() -> void:
	mouseOn = false
