class_name CardUI
extends Control

signal reparent_request(card_ui: CardUI)

signal play_card_request(card_ui: CardUI)

@export var card_data: CardData : set = _set_card

@onready var color = $CardBody
@onready var state = $CardState

@onready var image = $CardImage

@onready var        cost_label : Label = $CardCost
@onready var        name_label : Label = $CardName
@onready var description_label : Label = $CardDescription

@onready var card_state_machine: CardStateMachine = $CardStateMachine

@onready var parent := self.get_parent()

@onready var target: Node = null

func _ready() -> void:
	pass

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
		card_data.hide_target(target)
	
	card_data.show_target(area)
	
	target = area

func _on_drop_point_detector_area_exited(area: Area2D) -> void:
	if target == area:
		card_data.hide_target(area)
		
		target = null
