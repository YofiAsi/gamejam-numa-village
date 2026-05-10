extends Node2D
class_name PlusAnim

@onready var texture_rect: TextureRect = $HBoxContainer/TextureRect
var new_texture: CompressedTexture2D

func _ready() -> void:
	$AnimationPlayer.play("pllus")
	texture_rect.texture = new_texture

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	self.queue_free()
