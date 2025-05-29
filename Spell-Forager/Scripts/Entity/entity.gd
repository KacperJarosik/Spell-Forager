class_name Entity
extends Node

@onready var health_bar = $HealthBar

@onready var health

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
	health_bar.max_value = health
	health_bar.value = health

func update_health_bar() -> void:
	if health_bar:
		health_bar.value = clamp(health, 0, health_bar.max_value)
		
	if health <= 0:
		get_parent().remove_entity()
		queue_free()
