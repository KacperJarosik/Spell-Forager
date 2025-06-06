extends CardState

func enter() -> void:
	card_ui.state.text = 'RELEASED'
	card_ui.color.color = Color.hex(0xC9E4DE)
		
	if card_ui.targets.is_empty():
		card_ui.reparent(card_ui.parent)
	else:
		card_ui.play()
		
func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_requested.emit(self, CardState.State.CLICKED)
