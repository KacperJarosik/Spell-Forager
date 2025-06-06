extends Node2D

@onready var playerInstance = preload("res://Scenes/NightScenes/player_night.tscn").instantiate()
@onready var combatInstance = preload("res://Scenes/CombatMode/combat_display.tscn").instantiate()
@onready var chestInstance = preload("res://Scenes/NightScenes/chest.tscn").instantiate()
var enemyNode
var foundEnemy = false

signal encounter_ended()
signal chest_opened(loot)


func _ready() -> void:
	playerInstance.cameraLimit = 1915
	playerInstance.position = Vector2(400, 800)
	self.add_child(playerInstance)
	chestInstance.position = Vector2(960, 800)
	chestInstance.clicked_chest.connect(_on_chest_opened)
	self.add_child(chestInstance)
	
	
func _process(delta: float) -> void:
	if has_node("EnemyNight") and !foundEnemy:
		enemyNode = get_node("EnemyNight")
		enemyNode.encounter.connect(_on_encounter)
		foundEnemy = true


func _on_encounter():
	playerInstance.visible = false
	enemyNode.visible = false
	add_child(combatInstance)
	
	
func _on_end_combat():
	remove_child(combatInstance)
	remove_child(enemyNode)
	playerInstance.visible = true
	encounter_ended.emit()
	
	
func _on_chest_opened():
	print("Otwarto skrzynie")
	chest_opened.emit(null)
