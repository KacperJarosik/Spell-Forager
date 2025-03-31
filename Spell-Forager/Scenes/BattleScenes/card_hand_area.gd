class_name Hand
extends Container

signal card_hand_size_changed()

const CARD = preload("res://Scenes/card.tscn")

@export var hand_y_curve: Curve
@export var hand_rotation_curve: Curve

@export var max_rotation_degrees := 10
@export var x_sep := 20
@export var y_min := 50
@export var y_max := -50
	
func draw_card(card_data: CardData) -> void:
	if card_data == null:
		return

	var new_card = CARD.instantiate()
	add_child(new_card)
	
	new_card.card_data = card_data
	new_card.state.text = card_data.name
	
	card_hand_size_changed.emit()


func discard_card() -> void:
	if get_child_count() < 1:
		return
		
	var child := get_child(get_child_count() - 1)
	child.queue_free()
	
	card_hand_size_changed.emit()

func _update_cards() -> void:
	var cards := get_child_count()
	var all_cards_size := Card.SIZE.x * cards + x_sep * (cards - 1)
	var final_x_sep = x_sep
	
	# Adjust final separator if the cards exceed the available width
	if all_cards_size > size.x:
		final_x_sep = (size.x - Card.SIZE.x * cards) / (cards - 1)
		all_cards_size = size.x

	# Offset to center cards in the available width
	var offset := (size.x - all_cards_size) / 2
	
	# Position each card
	for i in range(cards):  # Iterate through each card index
		var card = get_child(i)
		var y_multiplier := hand_y_curve.sample(1.0 / (cards - 1) * i)
		var rot_multiplier := hand_rotation_curve.sample(1.0 / (cards - 1) * i)
		
		# If only one card, set position and rotation to defaults
		if cards == 1:
			y_multiplier = 0.0
			rot_multiplier = 0.0
		
		# Calculate the final x and y positions for each card
		var final_x: float = offset + Card.SIZE.x * i + final_x_sep * i
		var final_y: float = y_min + (y_max - y_min) * y_multiplier
		
		# Apply position and rotation
		card.position = Vector2(final_x, final_y)
		card.rotation_degrees = max_rotation_degrees * rot_multiplier

func _on_card_hand_size_changed() -> void:
	_update_cards()
