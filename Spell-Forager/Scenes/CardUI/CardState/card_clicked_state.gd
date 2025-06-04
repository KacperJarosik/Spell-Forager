extends CardState

func enter() -> void:
	card_ui.state.text = 'CLICKED'
	card_ui.color.color = Color.hex(0xC9E4DE)
	
func on_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		transition_requested.emit(self, CardState.State.DRAGGING)
