extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@export var sprite_collection: Array


func _ready() -> void:
	sprite.texture = sprite_collection.pick_random()
