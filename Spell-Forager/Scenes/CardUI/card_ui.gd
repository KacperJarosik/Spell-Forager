class_name CardUI
extends Control

signal reparent_request(card_ui: CardUI)

signal play_card_request(card_ui: CardUI)

@export var card_data: CardData : set = _set_card

@onready var color = $CardBody
@onready var state = $CardState

@onready var image = $SubViewport/CardVisual/CardImage

@onready var        cost_label : Label = $SubViewport/CardVisual/CardCost
@onready var        name_label : Label = $SubViewport/CardVisual/CardName
@onready var description_label : Label = $SubViewport/CardVisual/CardDescription

@onready var card_state_machine: CardStateMachine = $CardStateMachine

@onready var parent := self.get_parent()

@onready var target: Node = null

@onready var card_viewport := $SubViewport as SubViewport
@onready var render_target := $RenderTarget as TextureRect

signal burn_finished(card_ui: CardUI)

func burn_card_and_remove(direction: float) -> void:
	var mat := render_target.material
	if mat and mat is ShaderMaterial:
		mat.set_shader_parameter("direction", direction)
		var tween := create_tween()
		tween.tween_method(
			func(value): mat.set_shader_parameter("progress", value),
			-1.5, 1.5, 1.0
		)
		tween.connect("finished", Callable(self, "_on_burn_tween_finished"))
	else:
		# Fallback: just remove if no material
		_on_burn_tween_finished()

func _on_burn_tween_finished():
	burn_finished.emit(self)

func _ready() -> void:
	# Setup the viewport texture on the TextureRect
	render_target.texture = card_viewport.get_texture()
	
	# Optional: Apply shader material here
	var shader = preload("res://Sprites/Shaders/card_destructruction.gdshader")
	var mat = ShaderMaterial.new()
	mat.shader = shader
	mat.set_shader_parameter("burnColor", Color(0.5, 0.5, 0.5, 0.2)) # Translucent grey
	mat.set_shader_parameter("borderWidth", 0.02)
	mat.set_shader_parameter("noiseForce", 0.2)
	mat.set_shader_parameter("noiseTexture", preload("res://Sprites/Shaders/noise.png"))
	render_target.material = mat


func _set_card(input: CardData) -> void:
	if not is_node_ready():
		await ready
		
	card_data = input

	image.texture = load(card_data.image)
	
	cost_label.text = str(card_data.cost)
	name_label.text = card_data.name
	description_label.text = card_data.description

func _input(event: InputEvent) -> void:
	card_state_machine.on_input(event)

func _on_gui_input(event: InputEvent) -> void:
	card_state_machine.on_gui_input(event)

func _on_drop_point_detector_area_entered(area: Area2D) -> void:
	if target == area:
		return
	
	if target:
		hide_target(target)

	show_target(area)

	target = area

func _on_drop_point_detector_area_exited(area: Area2D) -> void:
	if target == area:
		hide_target(area)
		
		target = null

func show_target(target: Node) -> void:
	var tile	= target.get_parent()
	var parent	= tile.get_parent()

	for action in card_data.actions:
		match action['type']:
			ActionData.TYPES.move_action:
				parent.display_move_pattern(tile.side_position, tile.side, action['pattern'])
			ActionData.TYPES.area_attack, ActionData.TYPES.area_effect:
				parent.display_area_pattern(tile.side_position, tile.side, action['pattern'])

func hide_target(target: Node) -> void:
	var tile	= target.get_parent()
	var parent	= tile.get_parent()

	for action in card_data.actions:
		parent.display_base_pattern(
			tile.side_position,
			tile.side,
			convert_move_pattern_to_area_pattern(action['pattern'])
		)

func play_card(target: Node) -> void:
	var tile	= target.get_parent()
	var parent	= tile.get_parent()

	for action in card_data.actions:
		match action['type']:
			ActionData.TYPES.move_action:
				parent.execute_move_action(tile.side_position, tile.side, action['pattern'], action['haracteristics'])
			ActionData.TYPES.area_attack:
				parent.execute_area_attack_action(tile.side_position, tile.side, action['pattern'], action['haracteristics'])
			ActionData.TYPES.area_effect:
				parent.execute_area_effect_action(tile.side_position, tile.side, action['pattern'], action['haracteristics'])

func convert_move_pattern_to_area_pattern(move_pattern: Array) -> Array:
	var area_pattern: Array = []
	
	for y in range(3):
		var row: Array = []
		for x in range(3):
			if move_pattern[y][x] == 0:
				row.append(0)
			else:
				row.append(1)
		area_pattern.append(row)
	
	return area_pattern
