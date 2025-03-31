extends CardState

func enter() -> void:
	card.state.text = 'CLICKED'
	card.color.color = Color.hex(0xC9E4DE)
	
func on_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		transition_requested.emit(self, CardState.State.DRAGGING)
