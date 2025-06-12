class_name Opponent
extends Entity

var actions : Array

var next_action 

func get_targets(pattern: Array) -> Array:
	var targets := []
	var radius = pattern.size() / 2

	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			var pattern_val = pattern[dy + radius][dx + radius]
			if pattern_val == 1:
				targets.append(Vector2(dx, dy))
	return targets

func declare_action_next(position) -> void:
	if actions.is_empty():
		return
	
	var action = actions[randi() % actions.size()]
		
	var player_side_relatives = get_targets(action['pattern'][EntityData.SIDE.player])
	var opponent_side_relatives = get_targets(action['pattern'][EntityData.SIDE.opponent])
	
	var side: int
	var rel_target: Vector2

	if player_side_relatives.size() > 0 and opponent_side_relatives.size() > 0:
		side = randi() % 2
		rel_target = player_side_relatives[randi() % player_side_relatives.size()] if side == 0 else opponent_side_relatives[randi() % opponent_side_relatives.size()]
	elif player_side_relatives.size() > 0:
		side = 0
		rel_target = player_side_relatives[randi() % player_side_relatives.size()]
	elif opponent_side_relatives.size() > 0:
		side = 1
		rel_target = opponent_side_relatives[randi() % opponent_side_relatives.size()]
	else:
		next_action = null
		return

	var effects = action.get("effects", null)
	if effects == null:
		next_action = null
	else:
		next_action = {
			"side": side,
			"target_offset": rel_target,  # ← Relative to self
			"effects": effects
		}
