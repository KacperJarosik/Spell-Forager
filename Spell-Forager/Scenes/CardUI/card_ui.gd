class_name CardUI
extends Control

signal card_data_played(card_data: CardData, card_ui: CardUI)

@export var card_data: CardData : set = _set_card

@onready var color: ColorRect = $Color
@onready var state: Label = $Status

@onready var cost_label: Label = $CardCost
@onready var name_label: Label = $CardName
@onready var description_label: Label = $CardDescription

@onready var image: Sprite2D = $CardImage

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
	#cost_label.text = card_data.cost
	name_label.text = card_data.name
	description_label.text = card_data.description
	#image.texture = card_data.image

func _input(event: InputEvent) -> void:
	card_state_machine.on_input(event)
	
func _on_gui_input(event: InputEvent) -> void:
	card_state_machine.on_gui_input(event)
	
func _on_drop_point_detector_area_entered(area: Area2D) -> void:
	if not targets.has(area):
		targets.append(area)
	
	print(targets[0].get_parent().name)
	
		
func _on_drop_point_detector_area_exited(area: Area2D) -> void:
	targets.erase(area)
	
func play() -> void:
	card_data.play()
	card_data_played.emit(card_data, self)
