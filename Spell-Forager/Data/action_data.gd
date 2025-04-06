extends Node

enum TYPES {buff_effect, debuff_effect, movement_acction, projectile_attack, area_attack}

enum BUFF_EFFECT_NAME {}
enum DEBUFF_EFFECT_NAME {}
enum MOVEMENT_ACTION_NAME {none, up, down, left, right, storm}
enum PROJECTILE_ATTACK_NAME {}
enum AREA_OF_EFFECT_ATTACK_NAME {none, lightning_bolt, fire_ball}

# 0 - none | 1 - up | 2 - down | 3 - left | 4 - right #
const MOVEMENT_PATTERNS = [
#0
	[[0, 0, 0], 
	 [0, 0, 0], 
	 [0, 0, 0]], 
#1	
	[[0, 0, 0], 
	 [0, 1, 0], 
	 [0, 0, 0]],
#2	
	[[0, 0, 0], 
	 [0, 2, 0], 
	 [0, 0, 0]],
#3	
	[[0, 0, 0], 
	 [0, 3, 0], 
	 [0, 0, 0]],
#4	
	[[0, 0, 0], 
	 [0, 4, 0], 
	 [0, 0, 0]],
#5	
	[[4, 4, 2], 
	 [1, 1, 2], 
	 [1, 3, 3]],
]


# 0 - no | 1 - yes #
const AREA_PATTERNS = [
#0
	[[0, 0, 0], 
	 [0, 0, 0], 
	 [0, 0, 0]], 
#1	
	[[1, 0, 0], 
	 [1, 0, 0], 
	 [1, 0, 0]],
#2	
	[[0, 1, 0], 
	 [0, 1, 0], 
	 [0, 1, 0]],
#3	
	[[0, 0, 1], 
	 [0, 0, 1], 
	 [0, 0, 1]],
#4	
	[[1, 1, 1], 
	 [0, 0, 0], 
	 [0, 0, 0]],
#5	
	[[0, 0, 0], 
	 [1, 1, 1], 
	 [0, 0, 0]],
#6	
	[[0, 0, 0], 
	 [0, 0, 0], 
	 [1, 1, 1]],
#7	
	[[1, 1, 0], 
	 [1, 1, 0], 
	 [1, 1, 0]],
#8	
	[[0, 1, 1], 
	 [0, 1, 1], 
	 [0, 1, 1]],
#9	
	[[1, 0, 1], 
	 [1, 0, 1], 
	 [1, 0, 1]],
#10	
	[[1, 1, 1], 
	 [1, 1, 1], 
	 [0, 0, 0]],
#11
	[[0, 0, 0], 
	 [1, 1, 1], 
	 [1, 1, 1]],
#12	
	[[1, 1, 1], 
	 [0, 0, 0], 
	 [1, 1, 1]],
#13	
	[[1, 1, 1], 
	 [1, 1, 1], 
	 [1, 1, 1]],
]

const ACTIONS = {
	TYPES.buff_effect 		: BUFF_EFFECTS,
	TYPES.debuff_effect 	: DEBUFF_EFFECTS,
	TYPES.movement_acction 	: MOVEMENT_ACTIONS,
	TYPES.projectile_attack : PROJECTILE_ATTACKS,
	TYPES.area_attack 		: AREA_ATTACKS
}

const BUFF_EFFECTS = {
	
}

const DEBUFF_EFFECTS = {
	
}

const MOVEMENT_ACTIONS = {
	MOVEMENT_ACTION_NAME.none  : {
		'pattern' : MOVEMENT_PATTERNS[0]
	},
	MOVEMENT_ACTION_NAME.up    : {
		'pattern' : MOVEMENT_PATTERNS[1]
	},
	MOVEMENT_ACTION_NAME.down  : {
		'pattern' : MOVEMENT_PATTERNS[2]
	},
	MOVEMENT_ACTION_NAME.left  : {
		'pattern' : MOVEMENT_PATTERNS[3]
	},
	MOVEMENT_ACTION_NAME.right : {
		'pattern' : MOVEMENT_PATTERNS[4]
	},
	MOVEMENT_ACTION_NAME.storm : {
		'pattern' : MOVEMENT_PATTERNS[5]
	},
}

const PROJECTILE_ATTACKS = {
	
}


const AREA_ATTACKS = {
	AREA_OF_EFFECT_ATTACK_NAME.none : {
		'pattern' : AREA_PATTERNS[0]
	},
	AREA_OF_EFFECT_ATTACK_NAME.lightning_bolt : {
		'pattern' : AREA_PATTERNS[5]
	},
	AREA_OF_EFFECT_ATTACK_NAME.fire_ball : {
		'pattern' : AREA_PATTERNS[13]
	},
}
