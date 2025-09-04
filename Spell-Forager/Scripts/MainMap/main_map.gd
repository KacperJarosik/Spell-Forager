extends Node2D

@onready var intro = $Intro
@onready var loop = $Loop

func _ready() -> void:
	# Upewnij się, że intro nie gra na starcie
	intro.stop()
	intro.stream_paused = true

	# Upewnij się, że loop nie gra na starcie
	loop.stop()
	loop.stream_paused = true

	# Odtwarzanie intro
	intro.play()
	
	# Po zakończeniu intro, uruchom loop
	intro.connect("finished", _on_intro_finished)

func _on_intro_finished() -> void:
	loop.stream_paused = false
	loop.play()
