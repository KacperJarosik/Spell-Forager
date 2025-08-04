class_name Entity
extends Node

signal entity_died(entity)

var shader_time := 0.0
var shader_timer := 0.0
var shader_duration := 1.5
var current_effect := ""

@onready var shader = preload("res://Sprites/Shaders/combat_effects.gdshader")

@onready var death_shader = preload("res://Sprites/Shaders/death_pixel_dissolve.gdshader")
var death_shader_time := 0.0
var is_dying := false

@onready var sprite = $Sprite2D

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

func _process(delta: float) -> void:
	if is_dying:
		death_shader_time += delta
		if sprite.material != null:
			sprite.material.set_shader_parameter("death_time", death_shader_time)
		if death_shader_time >= shader_duration:
			queue_free()
		emit_signal("entity_died", self)
		return 

	if sprite.material is ShaderMaterial:
		shader_time += delta
		shader_timer += delta

		sprite.material.set_shader_parameter("time", shader_time)

		if shader_timer >= shader_duration:
			sprite.material = null
			current_effect = ""
			
		


func update_health_bar() -> void:
	if health_bar:
		health_bar.value = clamp(current_health, 0, health_bar.max_value)

	if current_health <= 0 and not is_dying:
		start_death_effect()

func die() -> void:
	emit_signal("entity_died", self)
	queue_free()
	
func flinch_move():
	var original_pos = sprite.position
	var tween = create_tween()
	var flinch_offset = Vector2(5, 0)
	var duration = 0.75

	tween.tween_property(sprite, "position", original_pos + flinch_offset, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(sprite, "position", original_pos, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)


func update_effect_indicators() -> void:
	frost_indicator.visible  = effects["frost"]["duration"] > 0
	burn_indicator.visible   = effects["burn"]["duration"] > 0
	poison_indicator.visible = effects["poison"]["duration"] > 0
	bleed_indicator.visible  = effects["bleed"]["duration"] > 0

	var effect_to_play := ""

	if effects["burn"]["duration"] > 0:
		effect_to_play = "burn"
	elif effects["frost"]["duration"] > 0:
		effect_to_play = "frost"
	elif effects["poison"]["duration"] > 0:
		effect_to_play = "poison"
	elif effects["bleed"]["duration"] > 0:
		effect_to_play = "bleed"

	# Play new effect if not already playing
	if effect_to_play != "" and effect_to_play != current_effect:
		apply_shader(effect_to_play)
	else:
		if effect_to_play == "":
			sprite.material = null
			current_effect = ""

	
func apply_shader(effect_name: String):
	if not sprite:
		return

	var shader_material = ShaderMaterial.new()
	shader_material.shader = shader

	var base := Color(1, 1, 1)
	var noise := Color(1, 1, 1)
	var icon_texture := Texture2D
	var icon_offset := Vector2(0.75, 0.75)
	var icon_scale := Vector2(0.2, 0.2)

	match effect_name:
		"frost":
			base = Color(0.5, 0.8, 1.0, 0.5)
			noise = Color(1.0, 1.0, 1.0, 0.3)
		"burn":
			base = Color(1.0, 0.3, 0.1, 0.5)
			noise = Color(1.0, 0.8, 0.3, 0.4)
		"poison":
			base = Color(0.2, 1.0, 0.2, 0.5)
			noise = Color(1.0, 0.8, 0.0, 0.3)
		"bleed":
			base = Color(0.8, 0.0, 0.1, 0.5)
			noise = Color(1.0, 0.2, 0.2, 0.3)
			
	shader_material.set_shader_parameter("base_color", base)
	shader_material.set_shader_parameter("noise_color", noise)
	shader_material.set_shader_parameter("effect_strength", 0.35)

	sprite.material = shader_material

	current_effect = effect_name
	shader_time = 0.0
	shader_timer = 0.0
	self.flinch_move()

func start_death_effect():
	var death_material = ShaderMaterial.new()
	death_material.shader = death_shader
	sprite.material = death_material
	death_shader_time = 0.0
	is_dying = true

	for key in effects.keys():
		effects[key]["duration"] = 0
		effects[key]["damage"] = 0

	health_bar.visible = false
	frost_indicator.visible = false
	burn_indicator.visible = false
	poison_indicator.visible = false
	bleed_indicator.visible = false
		
		
