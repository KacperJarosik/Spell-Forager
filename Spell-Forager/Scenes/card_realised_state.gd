extends CardState

func enter() -> void:
	card.state.text = 'RELEASED'
	card.color.color = Color.hex(0xC9E4DE)
		
	if card.targets.is_empty():
		card.reparent(card.parent)
		
func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_requested.emit(self, CardState.State.CLICKED)
