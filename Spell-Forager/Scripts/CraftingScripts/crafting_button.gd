extends Control

@onready var button = $Button
@onready var progress_bar = $ProgressBar
@onready var timer = $Timer

const HOLD_TIME := 2.0
var hold_progress := 0.0
var holding := false

func _ready():
	progress_bar.value = 0
	progress_bar.max_value = HOLD_TIME
	timer.wait_time = 0.01
	timer.timeout.connect(_on_timer_tick)
	button.button_down.connect(_on_button_down)
	button.button_up.connect(_on_button_up)

func _on_button_down():
	holding = true
	hold_progress = 0.0
	progress_bar.value = 0.0
	timer.start()

func _on_button_up():
	holding = false
	timer.stop()
	progress_bar.value = 0.0

func _on_timer_tick():
	if holding:
		hold_progress += timer.wait_time
		progress_bar.value = hold_progress
		if hold_progress >= HOLD_TIME:
			timer.stop()
			_on_fully_held()

func _on_fully_held():
	print("Przycisk wciśnięty przez 2 sekundy — akcja!")
	# Możesz tu np. wywołać jakąś funkcję lub wysłać sygnał
	holding = false
	progress_bar.value = 0.0
