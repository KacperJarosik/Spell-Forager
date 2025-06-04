extends Control

@export var enemyId: int = -1
@export var tiers: Array
@export var region = null
@export var bestiarySize: int

@onready var healthLabel = $HBoxContainer/LeftPage/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/Health
@onready var bleedResLabel = $HBoxContainer/LeftPage/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/BleedRes
@onready var poisonResLabel = $HBoxContainer/LeftPage/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/PoisonRes
@onready var moveResLabel = $HBoxContainer/LeftPage/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/MoveRes
@onready var nextButton = $HBoxContainer/RightPage/NextEnemy
@onready var previousButton = $HBoxContainer/LeftPage/PreviousEnemy
@onready var textureRect = $HBoxContainer/LeftPage/MarginContainer/VBoxContainer/CenterContainer/TextureRect

signal change_enemy(id: int, region)


func _ready():
	nextButton.pressed.connect(_on_next_button_click)
	previousButton.pressed.connect(_on_previous_button_click)
	
	
func _process(delta: float) -> void:
	_set_stats(0)
	

func _set_stats(tier: int):
	if enemyId >= 0:
		var selectedTier = tiers[tier]
		var enemyInstance = load(selectedTier["scene"]).instantiate()
		var texturePath = enemyInstance.get_node("Sprite2D").texture.resource_path
		var texture = load(texturePath) as Texture2D
		textureRect.texture = texture
		textureRect.texture
		healthLabel.text = str(selectedTier["health"])
		if selectedTier["resistances"].has("bleed"):
			bleedResLabel.text = str(selectedTier["resistances"]["bleed"])
		if selectedTier["resistances"].has("poison"):
			poisonResLabel.text = str(selectedTier["resistances"]["poison"])
		if selectedTier["resistances"].has("move"):
			moveResLabel.text = str(selectedTier["resistances"]["move"])


func _on_previous_button_click():
	if enemyId > 0:
		change_enemy.emit(enemyId - 1, region)
		
		
func _on_next_button_click():
	if enemyId + 1 < bestiarySize:
		change_enemy.emit(enemyId + 1, region)
