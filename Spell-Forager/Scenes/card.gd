class_name Card
extends Control

@export var card_data: CardData : set = _set_card

@onready var color: ColorRect = $Color
@onready var state: Label = $Status

@onready var card_state_machine: CardStateMachine = $CardStateMachine

@onready var parent := self.get_parent()

@onready var targets: Array[Node] = []

const SIZE = Vector2(125, 200)

func _ready() -> void:
	if not card_data:
		card_data = CardData.new() 

func _set_card(input: CardData) -> void:
	if not is_node_ready():
		await ready
		
	card_data = input

func _input(event: InputEvent) -> void:
	card_state_machine.on_input(event)
	
func _on_gui_input(event: InputEvent) -> void:
	card_state_machine.on_gui_input(event)
	
func _on_drop_point_detector_area_entered(area: Area2D) -> void:
	if not targets.has(area):
		targets.append(area)
	
	card_data.play()

func _on_drop_point_detector_area_exited(area: Area2D) -> void:
	targets.erase(area)
