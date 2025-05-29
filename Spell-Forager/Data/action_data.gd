extends Node

enum TYPES {move_action, projectile_attack, area_attack, area_effect}

enum EFFECT_NAME {none, up, down, left, right, storm, freeze, lightning_bolt, fire_ball, bleed, poison, burn, frost}

# 0 - none | 1 - up | 2 - down | 3 - left | 4 - right #
const MOVE_PATTERNS = [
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
#14
	[[0, 0, 0], 
	 [0, 1, 0], 
	 [0, 0, 0]],
#15
	[[0, 1, 0], 
	 [1, 1, 1], 
	 [0, 1, 0]],
]

# 0 - no | 1 - yes #
const CAST_AREA_PATTERNS = [
#0
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0]], 
#1	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 0, 0, 0], 
	 [0, 1, 0, 0, 0],
	 [0, 1, 0, 0, 0],
	 [0, 0, 0, 0, 0]], 
#2	effect
	[[0, 0, 0, 0, 0], 
	 [0, 0, 1, 0, 0], 
	 [0, 0, 1, 0, 0],
	 [0, 0, 1, 0, 0],
	 [0, 0, 0, 0, 0]], 
#3	
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 1, 0], 
	 [0, 0, 0, 1, 0],
	 [0, 0, 0, 1, 0],
	 [0, 0, 0, 0, 0]], 
#4	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0], 
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0]], 
#5	
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0]], 
#6	
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0],
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0]], 
#7	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 1, 0, 0], 
	 [0, 1, 1, 0, 0],
	 [0, 1, 1, 0, 0],
	 [0, 0, 0, 0, 0]], 
#8	
	[[0, 0, 0, 0, 0], 
	 [0, 0, 1, 1, 0], 
	 [0, 0, 1, 1, 0],
	 [0, 0, 1, 1, 0],
	 [0, 0, 0, 0, 0]], 
#9	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 0, 1, 0], 
	 [0, 1, 0, 1, 0],
	 [0, 1, 0, 1, 0],
	 [0, 0, 0, 0, 0]], 
#10	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0], 
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0]], 
#11
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0],
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0]], 
#12	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0], 
	 [0, 0, 0, 0, 0],
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0]], 
#13	
	[[0, 0, 0, 0, 0], 
	 [0, 1, 1, 1, 0], 
	 [0, 1, 1, 1, 0],
	 [0, 1, 1, 1, 0],
	 [0, 0, 0, 0, 0]],
	
#14
	[[0, 0, 0, 0, 0], 
	 [0, 0, 0, 0, 0], 
	 [0, 0, 1, 0, 0],
	 [0, 0, 0, 0, 0],
	 [0, 0, 0, 0, 0]],
]

const EFFECTS = {
	 #EFFECT_NAME.none : {
		 #'type' : TYPES.,
		 #'pattern' : '',
		 #'haracteristics' : {}
		#},
	
	EFFECT_NAME.up : {
		 'type' : TYPES.move_action,
		 'pattern' : MOVE_PATTERNS[1],
		 'haracteristics' : {
								'impact' : 1
							}
		},
		
	EFFECT_NAME.down : {
		 'type' : TYPES.move_action,
		 'pattern' : MOVE_PATTERNS[2],
		 'haracteristics' : {
								'impact' : 1
							}
		},
		
	EFFECT_NAME.left : {
		 'type' : TYPES.move_action,
		 'pattern' : MOVE_PATTERNS[3],
		 'haracteristics' : {
								'impact' : 1
							}
		},
		
	EFFECT_NAME.right : {
		 'type' : TYPES.move_action,
		 'pattern' : MOVE_PATTERNS[4],
		 'haracteristics' : {
								'impact' : 1
							}
		},
		
	EFFECT_NAME.storm : {
		 'type' : TYPES.move_action,
		 'pattern' : MOVE_PATTERNS[5],
		 'haracteristics' : {
								'impact' : 1
							}
		},
		
	EFFECT_NAME.freeze : {
		 'type' : TYPES.area_attack,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'damage' : 1
							}
		},
		
	EFFECT_NAME.lightning_bolt : {
		 'type' : TYPES.area_attack,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'damage' : 2
							}
		},
		
	EFFECT_NAME.fire_ball : {
		 'type' : TYPES.area_attack,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'damage' : 4
							}
		},
	
	EFFECT_NAME.bleed : {
		 'type' : TYPES.area_effect,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'type'   : 'bleed' ,
								'damage' : 1,
								'strength' : 1,
								'duration' : 4,
							}
		},
		
	EFFECT_NAME.poison : {
		 'type' : TYPES.area_effect,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'type'   : 'poison' ,
								'damage' : 1,
								'strength' : 1,
								'duration' : 4,
							}
		},
		
	EFFECT_NAME.burn : {
		 'type' : TYPES.area_effect,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'type'   : 'burn' ,
								'damage' : 1,
								'strength' : 1,
								'duration' : 4,
							}
		},
		
	EFFECT_NAME.frost : {
		 'type' : TYPES.area_effect,
		 'pattern' : AREA_PATTERNS[14],
		 'haracteristics' : {
								'type'   : 'frost' ,
								'damage' : 1,
								'strength' : 1,
								'duration' : 4,
							}
		},
}
