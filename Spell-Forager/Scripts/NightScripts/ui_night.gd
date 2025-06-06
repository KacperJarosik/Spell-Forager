extends Control

@onready var quitButton = $Quit
@onready var endFightButton = $EndFight
signal quit_pressed()
signal end_fight_pressed()


func _ready() -> void:
	quitButton.pressed.connect(_on_quit_pressed)
	endFightButton.pressed.connect(_on_end_fight_pressed)


func _on_quit_pressed():
	quit_pressed.emit()
	
	
func _on_end_fight_pressed():
	end_fight_pressed.emit()	
