extends Node

const ITEM_TIERS = {
	"Common": COMMON,
	"Rare": RARE,
	"Epic": EPIC,
	"Legendary": LEGENDARY
}

const COMMON = {
	"Berry": "res://Data/Crafting/Items/Common/berry.tres",
	"Pine Cone": "res://Data/Crafting/Items/Common/pine_cone.tres",
	"Vegetables": "res://Data/Crafting/Items/Common/vegetables.tres",
	"Shells": "res://Data/Crafting/Items/Common/shells.tres",
	"Fish": "res://Data/Crafting/Items/Common/fish.tres",
	"Snow": "res://Data/Crafting/Items/Common/snow.tres",
	
	"Others": {
		"Trash": "res://Data/Crafting/Items/Common/trash.tres",
		"Seaweed": "res://Data/Crafting/Items/Common/seaweed.tres",
		"Leaves": "res://Data/Crafting/Items/Common/leaves.tres",
		"Sticks": "res://Data/Crafting/Items/Common/sticks.tres"
	}
}

const RARE = {
	"Ice Shell": "res://Data/Crafting/Items/Rare/ice_shell.tres",
	"Golden Ingredients": "res://Data/Crafting/Items/Rare/golden_ingredients.tres",
	"Essence of Life": "res://Data/Crafting/Items/Rare/essence_of_life.tres",
	"Essence of Death": "res://Data/Crafting/Items/Rare/essence_of_death.tres"
}

const EPIC = {
	"Endless Flame": "res://Data/Crafting/Items/Epic/endless_flame.tres",
	"Void Essence": "res://Data/Crafting/Items/Epic/void_essence.tres",
	"Golden Scales": "res://Data/Crafting/Items/Epic/golden_scales.tres",
	"Death's Breath": "res://Data/Crafting/Items/Epic/deaths_breath.tres"
}

const LEGENDARY = {
	"Golden Ember": "res://Data/Crafting/Items/Legendary/golden_ember.tres",
	"Cornucopia": "res://Data/Crafting/Items/Legendary/cornucopia.tres"
}

const RECEIPES_ITEMS = {
	"Ice Shell": {
		"result": RARE["Ice Shell"],
		"ingredients": [COMMON["Snow"], COMMON["Snow"], COMMON["Shells"]]
	},
	
	"Golden Scales": {
		"result": EPIC["Golden Scales"],
		"ingredients": [COMMON["Fish"], COMMON["Fish"], RARE["Golden Ingredients"]]
	},
	
	"Essence of Life": {
		"result": RARE["Essence of Life"],
		"ingredients": [COMMON["Vegetables"], COMMON["Berry"], COMMON["Pine Cone"]]
	},
	
	"Essence of Death": {
		"result": RARE["Essence of Death"],
		"ingredients": [COMMON["Fish"], COMMON["Fish"]]
	},
	
	"Random Rare Item": {
		"result": RARE,
		"ingredients": [COMMON["Others"], COMMON["Others"], COMMON["Others"]]
	},
	
	"Void Essence": {
		"result": EPIC["Void Essence"],
		"ingredients": [RARE["Essence of Death"], RARE["Essence of Death"]]
	},
	
	"Golden Ember": {
		"result": LEGENDARY["Golden Ember"],
		"ingredients": [EPIC["Endless Flame"], EPIC["Golden Scales"]]
	},
	
	"Death's Breath": {
		"result": EPIC["Death's Breath"],
		"ingredients": [RARE["Essence of Death"], RARE["Ice Shell"]]
	}
}

const RECIPES_CARDS = {
	"Fireball": [COMMON, COMMON, RARE],
	"Ice Lance": [COMMON, RARE, RARE],
	"Meteor": [RARE, EPIC, LEGENDARY],
	"Heal": [COMMON, RARE, EPIC],
	"Lightning Bolt": [COMMON, RARE, RARE],
	"Sleep": [RARE, RARE, EPIC],
	"Earthquake": [RARE, EPIC, LEGENDARY],
	"Pyroclasm": [RARE, LEGENDARY, LEGENDARY],
	"Acid Rain": [COMMON, COMMON, COMMON],
	"Concussion": [COMMON, COMMON, COMMON],
	"Epiphany": [COMMON, COMMON, COMMON],
	"Minor Inconvenience": [COMMON, COMMON, COMMON],
	"Stone Surge": [COMMON, COMMON, COMMON]
}

const CARDS_TEXTURE = {
	"Fireball": "res://Sprites/Crafting/Cards/fireball_card.png",
	"Ice Lance": "",
	"Meteor": "",
	"Heal": "",
	"Lightning Bolt": "",
	"Sleep": "",
	"Earthquake": "",
	"Pyroclasm": "",
	"Acid Rain": "res://Sprites/Crafting/Cards/acid_rain_card.png",
	"Concussion": "res://Sprites/Crafting/Cards/Concussion.png",
	"Epiphany": "res://Sprites/Crafting/Cards/epiphany_card.png",
	"Minor Inconvenience": "res://Sprites/Crafting/Cards/minor_inconvenience.png",
	"Stone Surge": "res://Sprites/Crafting/Cards/stone_surge_card.png"
}
