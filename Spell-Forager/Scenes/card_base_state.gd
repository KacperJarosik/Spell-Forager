extends CardState

func enter() -> void:
	if not card.is_node_ready():
		await card.ready 
	
	card.state.text = 'BASE'
	card.color.color = Color.hex(0xFAEDCB)
	card.reparent(card.parent)

func on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed('left_mouse'):
		transition_requested.emit(self, CardState.State.CLICKED)
		
