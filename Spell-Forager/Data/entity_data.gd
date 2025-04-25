extends Node

enum SIDE { player, opponent }
enum REGION { forrest }
enum DIFFICULTY { easy, normal, hard }
enum OPPONENT_NAME { green_slime, blue_slime }
enum FEATURE_NAME { rock }

const ENTITIES = {
	"player"    : PLAYER,
	"opponents" : OPPONENTS_BY_REGION,
	"featurets" : FEATURES_BY_REGION
}

const PLAYER = {
	'scene' : "res://Scenes/Entity/Player/player.tscn",
	
	'spawn' : ActionData.AREA_PATTERNS[1],
	
	'health' : 20,
	
	'resistances' : {
					}
}


const OPPONENTS_BY_REGION = {
	REGION.forrest: FORREST_ENEMIES_BY_DIFFICULTY
}

const FEATURES_BY_REGION = {
	REGION.forrest: FORREST_FEATURES_BY_DIFFICULTY
}

# forrest enemies by difficulty
const FORREST_ENEMIES_BY_DIFFICULTY = {	
	DIFFICULTY.easy   : FORREST_ENEMIES_EASY_BY_NAME,
	DIFFICULTY.normal : FORREST_ENEMIES_NORMAL_BY_NAME,
	DIFFICULTY.hard   : FORREST_ENEMIES_HARD_BY_NAME,
}

const FORREST_FEATURES_BY_DIFFICULTY = {
	DIFFICULTY.easy   : FORREST_FEATURES_EASY,
	DIFFICULTY.normal : FORREST_FEATURES_NORMAL,
	DIFFICULTY.hard   : FORREST_FEATURES_HARD,
}

const FORREST_ENEMIES_EASY_BY_NAME = {
	OPPONENT_NAME.green_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/green_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[1],
		
		'actions' : [
						{
						'pattern' : { 
									SIDE.player   : ActionData.CAST_AREA_PATTERNS[0],
									SIDE.opponent : ActionData.CAST_AREA_PATTERNS[14]
								 	},
						'effects' :  [
										ActionData.EFFECTS[ActionData.EFFECT_NAME.up]
									 ]
						},
						
						{
						'pattern' : { 
									SIDE.player   : ActionData.CAST_AREA_PATTERNS[0],
									SIDE.opponent : ActionData.CAST_AREA_PATTERNS[14]
								 	},
						'effects' :  [
										ActionData.EFFECTS[ActionData.EFFECT_NAME.down]
									 ]
						},
						
						{
						'pattern' : { 
									SIDE.player   : ActionData.CAST_AREA_PATTERNS[0],
									SIDE.opponent : ActionData.CAST_AREA_PATTERNS[14]
								 	},
						'effects' :  [
										ActionData.EFFECTS[ActionData.EFFECT_NAME.left]
									 ]
						},
						
						{
						'pattern' : { 
									SIDE.player   : ActionData.CAST_AREA_PATTERNS[0],
									SIDE.opponent : ActionData.CAST_AREA_PATTERNS[14]
								 	},
						'effects' :  [
										ActionData.EFFECTS[ActionData.EFFECT_NAME.right]
									 ]
						},
					],
		
		'health' : 6,
		
		'resistances' : {
						}
	},
	
	OPPONENT_NAME.blue_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/blue_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[2],
		
		'actions' : [
					{
						'pattern' : { 
									SIDE.player   : ActionData.CAST_AREA_PATTERNS[14],
									SIDE.opponent : ActionData.CAST_AREA_PATTERNS[14]
								 	},
						'effect' :  [
									ActionData.EFFECTS[ActionData.EFFECT_NAME.fire_ball]
									]
					}
					],
		
		'health' : 8,
		
		'resistances' : {
						}
	}
}

const FORREST_ENEMIES_NORMAL_BY_NAME = {
	OPPONENT_NAME.green_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/green_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[1],
		
		'actions' : [],
		
		'health' : 0,
		
		'resistances' : {}
	},
	
	OPPONENT_NAME.blue_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/blue_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[2],
		
		'actions' : [],
		
		'health' : 0,
		
		'resistances' : {}
	}
}

const FORREST_ENEMIES_HARD_BY_NAME = {
	OPPONENT_NAME.green_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/green_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[1],
		
		'actions' : [],
		
		'health' : 0,
		
		'resistances' : {}
	},
	
	OPPONENT_NAME.blue_slime : {
		'scene'  : "res://Scenes/Entity/Opponent/blue_slime.tscn",
			
		'spawn' : ActionData.AREA_PATTERNS[2],
		
		'actions' : [],
		
		'health' : 0,
		
		'resistances' : {}
	}
}

const FORREST_FEATURES_EASY = {
	FEATURE_NAME.rock : {
		'scene'  : "res://Scenes/Entity/Feature/rock.tscn",
	
		'spawn' : ActionData.AREA_PATTERNS[13],
		
		'health' : 0,
		
		'resistances' : {}
	}
}

const FORREST_FEATURES_NORMAL = {
	FEATURE_NAME.rock : {
		'scene'  : "res://Scenes/Entity/Feature/rock.tscn",
		
		'spawn' : ActionData.AREA_PATTERNS[13],
		
		'health' : 0,
		
		'resistances' : {}
	}
}

const FORREST_FEATURES_HARD = {
	FEATURE_NAME.rock : {
		'scene'  : "res://Scenes/Entity/Feature/rock.tscn",
		
		'spawn' : ActionData.AREA_PATTERNS[13],
		
		'health' : 0,
		
		'resistances' : {}
	}
}
