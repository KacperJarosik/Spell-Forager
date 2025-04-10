extends Control

@export var enemyId: int = -1
@export var tiers: Array

@onready var healthLabel = $HBoxContainer/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/Health
@onready var bleedResLabel = $HBoxContainer/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/BleedRes
@onready var poisonResLabel = $HBoxContainer/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/PoisonRes
@onready var moveResLabel = $HBoxContainer/MarginContainer/VBoxContainer/VBoxContainer/GridContainer/MoveRes

func _ready():
	_set_stats(0)
	

func _set_stats(tier: int):
	if enemyId >= 0:
		var selectedTier = tiers[tier]
		var stats = EntityData.ENEMY_ATTRIBUTES[selectedTier[0]][BattleGlobals.BattleDifficulty.Novice]
		healthLabel.text = stats["health"]
		bleedResLabel.text = stats["resistancce"]["bleed"]
		poisonResLabel.text = stats["resistancce"]["poison"]
		moveResLabel.text = stats["resistancce"]["move"]
