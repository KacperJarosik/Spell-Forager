class_name Feature
extends Entity

var sprite_paths := [
    "res://Sprites/entity/stone/stone_1.png",
    "res://Sprites/entity/stone/stone_2.png",
    "res://Sprites/entity/stone/stone_3.png",
    "res://Sprites/entity/stone/stone_4.png"
]

func _ready():
    if name.to_lower().find("rock") != -1:
        var sprite = Sprite2D.new()
        var path = sprite_paths[randi() % sprite_paths.size()]
        sprite.texture = load(path)
        sprite.scale = Vector2(0.45, 0.45)
        add_child(sprite)