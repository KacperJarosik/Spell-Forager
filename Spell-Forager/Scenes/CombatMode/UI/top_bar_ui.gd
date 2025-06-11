extends Control

@onready var panel : Panel = $Panel
@onready var label : Label = $Label

func set_panel_color(color : Color) -> void:
	panel.color = color

func set_label_text(text : String) -> void:
	label.text = text
