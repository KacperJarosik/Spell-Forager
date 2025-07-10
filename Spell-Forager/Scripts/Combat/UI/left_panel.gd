extends Panel

signal skip_turn_request

@onready var label : Label = $Panel/VBoxContainer/MPLabel

func set_label_text(text : String) -> void:
	label.text = text

func _on_button_pressed() -> void:
	skip_turn_request.emit()
