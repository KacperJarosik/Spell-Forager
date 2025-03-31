extends CardState

func enter() -> void:
	card.state.text = 'DRAGGING'
	card.color.color = Color.hex(0xF2C6DE)
	card.reparent(get_tree().current_scene)

func on_input(event: InputEvent) -> void:	
	if event is InputEventMouseMotion:
		card.global_position = card.get_global_mouse_position() - card.size / 2
		
	if event.is_action_pressed('right_mouse'):
		transition_requested.emit(self, CardState.State.BASE)
		
	elif event.is_action_released('left_mouse') or  event.is_action_pressed('left_mouse'):
		transition_requested.emit(self, CardState.State.RELEASED)
