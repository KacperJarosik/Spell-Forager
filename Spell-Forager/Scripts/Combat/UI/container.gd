extends Container
class_name CardContainer

signal card_play_request(card_ui: CardUI)

@onready var flow_handler : FlowHandler = get_node("../../../../../")
@onready var entity_handler : EntityHandler = get_node("../../../../../EntityHandler")

func add_card(card_data: CardData) -> void:
	if card_data == null:
		return

	var card_scene = await load("res://Scenes/CardUI/card_ui.tscn")
	var card_ui = card_scene.instantiate()
	add_child(card_ui)

	card_ui._set_card(card_data)
	
	card_ui.reparent_request.connect(_on_reparent_request)
	card_ui.play_card_request.connect(_on_card_play_request)
	_update_cards()

func remove_card(card_ui: CardUI) -> void:
	# Connect to burn finished signal
	card_ui.burn_finished.connect(_on_card_burn_finished)
	
	# Start burn animation with a random direction (or fixed if you want)
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	var direction = rng.randf_range(0.0, 360.0)
	
	card_ui.burn_card_and_remove(direction)
	
func _on_card_burn_finished(card_ui: CardUI) -> void:
	card_ui.queue_free()
	_update_cards()

func _on_burn_finished() -> void:
	emit_signal("burn_finished", self)

func _on_card_play_request(card_ui: CardUI) -> void:
	card_play_request.emit(card_ui)

func _on_reparent_request(card_ui: CardUI) -> void:
	card_ui.reparent(self)
	_update_cards()

# NOTE
# current interpretation designed only for testing
# TODO
# needs to be updated 
# with better visual curve
func _update_cards() -> void:
	var cards = get_children()
	if cards.is_empty():
		return

	var card_width = cards[0].get_rect().size.x
	var card_height = cards[0].get_rect().size.y
	var spacing = card_width * 1.2

	var total_width = spacing * (cards.size() - 1) + card_width
	var container_width = get_size().x
	var container_height = get_size().y

	var start_x = (container_width - total_width) / 2
	var center_y = (container_height - card_height) / 2

	for i in range(cards.size()):
		var card = cards[i]
		card.position.x = start_x + i * spacing
		card.position.y = center_y
