extends Node2D
class_name MoveComp

@export var sprite: AnimationManager
@export var ACCELERATION: float = 1000.0
@export var MAX_SPEED: float = 300.0


@onready var parent: CharacterBody2D = self.get_parent()

var target_location: Vector2  # Where the NPC should move
var is_moving: bool = false  # Whether the NPC is currently moving
var curr_speed: float = 0.0

func stop() -> void:
	is_moving = false

func move_to(location: Vector2) -> void:
	target_location = location
	is_moving = true

func _process(delta: float) -> void:
	if not is_moving or target_location == null:
		return

	# Calculate direction to the target
	var desired_velocity = (target_location - global_position).normalized() * self.MAX_SPEED
	var max_speed_change = delta * ACCELERATION
	
	parent.velocity = lerp(parent.velocity, desired_velocity, max_speed_change / MAX_SPEED)

	if global_position.distance_to(target_location) < 5.0:
		stop()
		return
		
	# Animate the sprite based on the direction
	if sprite.animation != "walk":
		sprite.play_animation("walk")
	
	sprite.manager_flip_h(parent.velocity.x < 0)
	parent.move_and_slide()

 	#Stop moving if close enough to the target
