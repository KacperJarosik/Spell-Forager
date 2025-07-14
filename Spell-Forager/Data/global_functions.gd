extends Node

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