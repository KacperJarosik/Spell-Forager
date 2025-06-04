extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fall()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func fall():
	$AnimationPlayer.play("falling")
	await get_tree().create_timer(0.5).timeout
	InventoryManager.add_item("Vegetables")
	queue_free()
