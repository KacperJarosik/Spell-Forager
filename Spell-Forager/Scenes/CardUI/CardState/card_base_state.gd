extends CardState

func enter() -> void:
	if not card_ui.is_node_ready():
		await card_ui.ready 
	
	card_ui.state.text = 'BASE'
	card_ui.color.color = Color(1, 1, 1, 1)
	card_ui.scale = Vector2(1, 1)
	
	card_ui.reparent_request.emit(card_ui)

func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_request.emit(self, CardState.State.CLICKED)

func on_mouse_entered() -> void:
	pass

func on_mouse_exited() -> void:
	pass
