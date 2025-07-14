class_name Entity
extends Node

signal entity_died(entity)

@onready var health_bar       = $HealthBar

@onready var frost_indicator  = $FrostIndicator
@onready var burn_indicator   = $BurnIndicator
@onready var poison_indicator = $PoisonIndicator
@onready var bleed_indicator  = $BleedIndicator

@onready var base_health   
@onready var current_health

@onready var resistances : Dictionary = {
	'frost' : {
		'protection'   : 0,
	},
	
	'burn' : {
		'protection'   : 0,
	},
	
	'poison' : {
		'protection'   : 0,
	},
	
	'bleed' : {
		'protection'   : 0,
	} 
}

@onready var effects : Dictionary = {
	'frost' : {
		'damage'   : 0,
		'duration' : 0
	},
	
	'burn' : {
		'damage'   : 0,
		'duration' : 0
	},
	
	'poison' : {
		'damage'   : 0,
		'duration' : 0
	},
	
	'bleed' : {
		'damage'   : 0,
		'duration' : 0
	}
}

func _ready() -> void:
	health_bar.max_value = base_health
	health_bar.value = current_health

func update_health_bar() -> void:
	if health_bar:
		health_bar.value = clamp(current_health, 0, health_bar.max_value)

	if current_health <= 0:
		die()

func die() -> void:
	emit_signal("entity_died", self)
	queue_free()
	
func update_effect_indicators() -> void:
	frost_indicator.visible  = effects["frost"]["duration"] > 0
	burn_indicator.visible   = effects["burn"]["duration"] > 0
	poison_indicator.visible = effects["poison"]["duration"] > 0
	bleed_indicator.visible  = effects["bleed"]["duration"] > 0
