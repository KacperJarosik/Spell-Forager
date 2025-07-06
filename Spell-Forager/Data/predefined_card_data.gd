extends Node

const CARDS = {
	'none' : {
		'image' : '',

		'cost' : 0,
		
		'name' : 'none',
		'description' : 'none',
		
		'actions' : [
			
		]
	},
	
	'up' : {
		'image' : '',

		'cost' : 1,
		
		'name' : 'up',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.up]
		]
	},
	
	'down' : {
		'image' : '',

		'cost' : 1,
		
		'name' : 'down',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.down]
		]
	},
	
	'left' : {
		'image' : '',

		'cost' : 1,
		
		'name' : 'left',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.left]
		]
	},
	
	'right' : {
		'image' : '',

		'cost' : 1,
		
		'name' : 'right',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.right]
		]
	},
	
	'freeze' : {
		'image' : '',

		'cost' : 2,
		
		'name' : 'freeze',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.freeze]
		]
	},
	
	'bleed' : {
		'image' : '',

		'cost' : 1,
		
		'name' : 'bleed',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.bleed]
		]
	},
	
	'poison' : {
		'image' : '',
	
		'cost' : 1,
		
		'name' : 'poison',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.poison]
		]
	},
	
	'burn' : {
		'image' : '',
	
		'cost' : 1,
		
		'name' : 'burn',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.burn]
		]
	},
	
	'frost' : {
		'image' : '',
	
		'cost' : 2,
		
		'name' : 'frost',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.frost]
		]
	},
}
