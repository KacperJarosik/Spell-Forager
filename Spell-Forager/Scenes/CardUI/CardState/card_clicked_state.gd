extends CardState

func enter() -> void:
	card_ui.state.text = 'CLICKED'
	card_ui.color.color = Color(1, 1, 1, 1)
	card_ui.scale = Vector2(1, 1)

func on_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		transition_request.emit(self, CardState.State.DRAGGING)
		return
		
	transition_request.emit(self, CardState.State.BASE)
