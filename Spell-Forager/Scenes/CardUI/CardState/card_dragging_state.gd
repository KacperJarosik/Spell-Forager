extends CardState

func enter() -> void:
	card_ui.state.text = 'DRAGGING'
	card_ui.color.color = Color(1, 1, 1, 0.5)
	card_ui.scale = Vector2(0.6, 0.6)
	
	card_ui.reparent(get_tree().current_scene)
	
func on_input(event: InputEvent) -> void:	
	if event is InputEventMouseMotion:
		card_ui.global_position = card_ui.get_global_mouse_position() - card_ui.size / 2
		
	if event.is_action_pressed('right_mouse'):
		transition_request.emit(self, CardState.State.BASE)
		return
		
	if event.is_action_released('left_mouse') or  event.is_action_pressed('left_mouse'):
		transition_request.emit(self, CardState.State.RELEASED)
		return
