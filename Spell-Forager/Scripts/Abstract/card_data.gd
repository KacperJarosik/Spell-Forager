class_name CardData
extends Resource

@export var 	  image : String

@export var        cost : int
@export var        name : String
@export var description : String

@export var actions : Array

func show_target(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	for action in actions:
		if action['type'] == ActionData.TYPES.move_action:
			parent.display_move_pattern(tile.side_position, tile.side, action['pattern'])
		elif action['type'] == ActionData.TYPES.area_attack:
			parent.display_area_pattern(tile.side_position, tile.side, action['pattern'])
		elif action['type'] == ActionData.TYPES.area_effect:
			parent.display_area_pattern(tile.side_position, tile.side, action['pattern'])
		
func hide_target(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	for action in actions:
		parent.display_base_pattern(tile.side_position, tile.side, convert_move_pattern_to_area_pattern(action['pattern']))
		
func play(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	
	for action in actions:
		if action['type'] == ActionData.TYPES.move_action:
			parent.execute_move_action(tile.side_position, tile.side, action['pattern'], action['haracteristics'])
		elif action['type'] == ActionData.TYPES.area_attack:
			parent.execute_area_attack_action(tile.side_position, tile.side, action['pattern'], action['haracteristics'])
		elif action["type"] == ActionData.TYPES.area_effect:
			parent.execute_area_effect_action(tile.side_position, tile.side, action["pattern"], action["haracteristics"])

# TODO
# needs to be put into global file
# to eliminate multiple instances of the same code
# across different scripts
func convert_move_pattern_to_area_pattern(move_pattern: Array) -> Array:
	var area_pattern: Array = []
	
	for y in range(3):
		var row: Array = []
		for x in range(3):
			if move_pattern[y][x] == 0:
				row.append(0)
			else:
				row.append(1)
		area_pattern.append(row)
	
	return area_pattern
