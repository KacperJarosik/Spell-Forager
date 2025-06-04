extends Node

const ROOMS = {
	'none' : {
		'region'     : EntityData.REGION.forrest,
		'difficulty' : EntityData.DIFFICULTY.easy,
		
		'features'   : {
			EntityData.SIDE.player   : ["rock", "rock", "rock", "rock"],
			EntityData.SIDE.opponent : ["rock", "rock", "rock", "rock"]
		},
		'opponents'  : ["green_slime", "green_slime", "blue_slime"],
	}
}
