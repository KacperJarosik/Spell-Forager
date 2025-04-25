class_name Opponent
extends Entity

var actions : Array

var last_action
var next_action 

func get_targets(caster_pos: Vector2, pattern: Array, grid_size: int = 3) -> Array:
	var cx = int(caster_pos.x)
	var cy = int(caster_pos.y)
	var pattern_size = pattern.size()
	var radius = pattern_size / 2
	var targets := []

	for dy in range(-radius, radius + 1):
		for dx in range(-radius, radius + 1):
			var px = cx + dx
			var py = cy + dy

			var pattern_val = pattern[dy + radius][dx + radius]
			
			if px >= 0 and px < grid_size and py >= 0 and py < grid_size and pattern_val == 1:
				targets.append(Vector2(px, py))

	return targets

func declare_action_next(caster_pos: Vector2) -> void:
	if len(actions) == 0:
		return
	
	var action = actions[randi() % len(actions)]
		
	var player_side_targets = get_targets(caster_pos, action['pattern'][EntityData.SIDE.player])
	var opponet_side_targets = get_targets(caster_pos, action['pattern'][EntityData.SIDE.opponent])
	
	var side
	var target
	if len(player_side_targets) != 0 && len(opponet_side_targets) != 0:
		side = randi() % 2
		
		if side == 0:
			target  = player_side_targets[randi() % len(player_side_targets)]
		
		if side == 1:
			target  = opponet_side_targets[randi() % len(opponet_side_targets)]
			
	elif len(player_side_targets) != 0:
		side = 0
		target  = player_side_targets[randi() % len(player_side_targets)]
		
	elif len(opponet_side_targets) != 0:
		side = 1
		target  = opponet_side_targets[randi() % len(opponet_side_targets)]
		
	var effects = action.get("effects", null)
	if effects == null:
		next_action = null
		return
	else:
		next_action = {
						'side' : side,
						'target' : target,
						'effects' : effects
					  }
		return

func execute_action_next() -> void:
	pass
