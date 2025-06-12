extends Control

@onready var book = $HBoxContainer/Book
@onready var animatedSprite = $HBoxContainer/AnimatedSprite2D
@onready var contentInstance = preload("res://Scenes/CraftingScenes/crafting_content.tscn").instantiate()

@onready var sfxPlayer = $SFXPlayer
@onready var openSound = preload("res://Sounds/Menu/book_open.ogg")
@onready var closeSound = preload("res://Sounds/Menu/book_close.ogg")
@onready var pageFlipSound = preload("res://Sounds/Menu/book_page_flip.ogg")

var page = 0


func _ready() -> void:
	contentInstance.visible = false
	contentInstance.page_changed.connect(_on_page_change)
	book.add_child(contentInstance)
	contentInstance.set_cards(0)
	self.visible = false
	switch_visible()


func switch_visible():
	if self.visible:
		contentInstance.visible = false
		animatedSprite.play("close_book")
		play_sound(closeSound)
		await animatedSprite.animation_finished
		self.visible = false
	else:
		self.visible = true
		animatedSprite.play("open_book")
		play_sound(openSound)
		await animatedSprite.animation_finished
		contentInstance.visible = true


func play_sound(sound):
	sfxPlayer.stream = sound
	sfxPlayer.play()


func _on_page_change(next: bool):
	if next:
		var craftingKeys = CraftingData.RECIPES_CARDS.keys()
		if page < craftingKeys.size() / 6:
			contentInstance.visible = false
			animatedSprite.play("flip_left")
			page += 1
	else:
		if page > 0:
			contentInstance.visible = false
			animatedSprite.play("flip_right")
			page -= 1
	contentInstance.set_cards(page)
	await animatedSprite.animation_finished
	contentInstance.visible = true
