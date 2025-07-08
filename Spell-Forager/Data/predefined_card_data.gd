extends Node

const CARDS = {
	'none' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 0,
		
		'name' : 'none',
		'description' : 'none',
		
		'actions' : [
			
		]
	},
	
	'up' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 1,
		
		'name' : 'up',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.up]
		]
	},
	
	'down' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 1,
		
		'name' : 'down',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.down]
		]
	},
	
	'left' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 1,
		
		'name' : 'left',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.left]
		]
	},
	
	'right' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 1,
		
		'name' : 'right',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.right]
		]
	},
	
	'freeze' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 2,
		
		'name' : 'freeze',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.freeze]
		]
	},
	
	'bleed' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",

		'cost' : 1,
		
		'name' : 'bleed',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.bleed]
		]
	},
	
	'poison' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",
	
		'cost' : 1,
		
		'name' : 'poison',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.poison]
		]
	},
	
	'burn' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",
	
		'cost' : 1,
		
		'name' : 'burn',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.burn]
		]
	},
	
	'frost' : {
		'image' : "res://Sprites/Combat/Cards/image/none.png",
	
		'cost' : 2,
		
		'name' : 'frost',
		'description' : 'none',
		
		'actions' : [
			ActionData.EFFECTS[ActionData.EFFECT_NAME.frost]
		]
	},
}
