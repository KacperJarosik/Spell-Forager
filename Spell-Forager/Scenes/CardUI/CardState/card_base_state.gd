extends CardState

func enter() -> void:
	if not card_ui.is_node_ready():
		await card_ui.ready 
	
	card_ui.state.text = 'BASE'
	card_ui.color.color = Color.hex(0xFAEDCB)
	card_ui.scale = Vector2(1, 1)
	
	card_ui.reparent(card_ui.parent)

func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_requested.emit(self, CardState.State.CLICKED)
		
