extends Control

@onready var left = $HBoxContainer/Left
@onready var middle = $HBoxContainer/Middle
@onready var right = $HBoxContainer/Right
@onready var button = $ButtonArea
@onready var center = preload("res://Sprites/MenuSprites/Buttons/center.png")
@onready var centerClicked = preload("res://Sprites/MenuSprites/Buttons/center_clicked.png")
@onready var side = preload("res://Sprites/MenuSprites/Buttons/side.png")
@onready var sideHover = preload("res://Sprites/MenuSprites/Buttons/side_hover.png")
@onready var sideClicked = preload("res://Sprites/MenuSprites/Buttons/side_clicked.png")
@export var text: String


func _ready():
	button.connect("pressed", _on_pressed)
	button.connect("mouse_entered", _on_hover)
	button.connect("mouse_exited", _on_normal)
	left.flip_h = true

	_on_normal()
	

func _process(delta: float) -> void:
	button.text = text


func _on_pressed():
	left.texture = sideClicked
	middle.texture = centerClicked
	right.texture = sideClicked


func _on_hover():
	left.texture = sideHover
	middle.texture = center
	right.texture = sideHover


func _on_normal():
	left.texture = side
	middle.texture = center
	right.texture = side
