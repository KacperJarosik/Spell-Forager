extends Node

const CARDS = {
	'none' : {
		'cost' : 0,
		
		'name' : 'none',
		'description' : 'none',
		
		'actions' : [
			
		]
	},
	
	'up' : {
		'cost' : 1,
		
		'name' : 'up',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.up]
		]
	},
	
	'down' : {
		'cost' : 1,
		
		'name' : 'down',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.down]
		]
	},
	
	'left' : {
		'cost' : 1,
		
		'name' : 'left',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.left]
		]
	},
	
	'right' : {
		'cost' : 1,
		
		'name' : 'right',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.right]
		]
	},
	
	'freeze' : {
		'cost' : 2,
		
		'name' : 'freeze',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.freeze]
		]
	},
	
	'bleed' : {
		'cost' : 1,
		
		'name' : 'bleed',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.bleed]
		]
	},
	
	'poison' : {
		'cost' : 1,
		
		'name' : 'poison',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.poison]
		]
	},
	
	'burn' : {
		'cost' : 1,
		
		'name' : 'burn',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.burn]
		]
	},
	
	'frost' : {
		'cost' : 2,
		
		'name' : 'frost',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.frost]
		]
	},
}
