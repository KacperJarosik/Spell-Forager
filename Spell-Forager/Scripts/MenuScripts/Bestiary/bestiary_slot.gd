extends Control

@export var bestiaryEntry: BestiaryEntry
signal slot_clicked(item: BestiaryEntry)
var mouseOn = false

func _ready() -> void:
	set_focus_mode(Control.FOCUS_ALL)
	set_process_input(true)
	if bestiaryEntry:
		$Panel/MarginContainer/VBoxContainer/TextureRect.texture = bestiaryEntry.texture
		$Panel/MarginContainer/VBoxContainer/Label.text = bestiaryEntry.name

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and bestiaryEntry:
		slot_clicked.emit(bestiaryEntry)

func _on_mouse_entered() -> void:
	mouseOn = true

func _on_mouse_exited() -> void:
	mouseOn = false
