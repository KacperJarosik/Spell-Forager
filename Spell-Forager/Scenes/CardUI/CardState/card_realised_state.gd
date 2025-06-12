extends CardState

func enter() -> void:
	card_ui.state.text = 'RELEASED'
	card_ui.color.color = Color(1, 1, 1, 0.5)
	card_ui.scale = Vector2(1, 1)
		
	if card_ui.target == null:
		card_ui.reparent_request.emit(card_ui)
		return
	
	card_ui.play_card_request.emit(card_ui)

func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_request.emit(self, CardState.State.CLICKED)
