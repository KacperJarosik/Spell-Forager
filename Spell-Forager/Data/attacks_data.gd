extends Node

# I HAVE NO IDEA HOW TO STORE ATACK DATA


enum AttackTypes {Projectile, AOE, GroundAOE, Buff, Debuff,Move}
enum Direction {up,down,left,right}

const AOE_PATTERNS = {
	# 2 represents the spawn centre so we offset from that
	"tile":[2],
	"diamond":[
		[0,1,0],
		[1,2,1],
		[0,1,0]],
	"square2":[
		[1,1],
		[1,2]],
	"square3":[
		[1,1,1],
		[1,2,1],
		[1,1,1]],
	"row3":[1,1,2],

}

const ATTACKS = {
	"mitosis":null,
	
	"throwGoo":{
		# Chance for it to miss not sure about it though
		"stats_by_difficulty": {
		BattleGlobals.BattleDifficulty.Novice: { "accuracy": 60, "damage": 5 },
		BattleGlobals.BattleDifficulty.Trained: { "accuracy": 80, "damage": 8 },
		BattleGlobals.BattleDifficulty.Veteran: { "accuracy": 100, "damage": 12 },
		BattleGlobals.BattleDifficulty.Champion: { "accuracy": 120, "damage": 15 }
		},
		#Where the attack can be used
		"useTiles":[
			[1,1,0],
			[1,1,0],
			[1,1,0]],
		# ordef of actions
		"attackTypes":[AttackTypes.AOE,AttackTypes.Move],
		# We give attack pattern and offset, we can add many attack patterns for combined effects
		"AOE":[[AOE_PATTERNS["diamond"],Vector2i(-2,0)]],
		"buff":[],
		"debuff":[],
		"projectile":[],
		"push": [
 			[  0,  Direction.up,    0  ],
			[Direction.left,  0,  Direction.right ],
			[  0, Direction.down,   0  ]],
		"move_self":[[Direction.right,1]]
		},

	"slash":null,
	
}

const ENEMY_ATTACKS = {
	"greenSlime": {
		"throwGoo": ATTACKS["throwGoo"]
	}
}

# How I want to structure attacks but I don't know how to give info about tiles that can be attacked
var Attack = {
	# Chance for it to miss not sure about it though
	"accuracy":50,
	"useTiles":[
		[1,1,1],
		[1,1,1],
		[1,1,1]],
	"attackTypes":[AttackTypes.AOE],
	# We give attack pattern and offset, we can add many attack patterns for combined effects
	"AOE":[[AOE_PATTERNS["diamond"],Vector2i(-3,0)]],
	"buff":[],
	"debuff":[],
	"projectile":[],
	"push":[],
	
	"move_self":[[Direction.up,1]]
}
