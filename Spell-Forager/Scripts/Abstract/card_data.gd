class_name CardData
extends Resource

@export var cost: String
@export var name: String
@export var image: Texture
@export var type: String
@export var description: String

@export var actions : Array

func show_target(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	for action in actions:
		if action['type'] == ActionData.TYPES.move_action:
			parent.display_movement_pattern(tile.side_position, tile.side, action['pattern'])
		elif action['type'] == ActionData.TYPES.area_attack:
			parent.display_area_pattern(tile.side_position, tile.side, action['pattern'])
		
func hide_target(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	for action in actions:
		parent.display_base_pattern(tile.side_position, tile.side, action['pattern'])
		
func play(target : Node) ->void:
	var tile = target.get_parent()
	var parent = tile.get_parent()
	
	for action in actions:
		if action['type'] == ActionData.TYPES.move_action:
			parent.execute_movment_action(tile.side_position, tile.side, action['pattern'])
			pass
		elif action['type'] == ActionData.TYPES.area_attack:
			print('attack')
			pass
