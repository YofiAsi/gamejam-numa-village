extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 200.0

func _physics_process(delta: float) -> void:	
	self.velocity = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down")).normalized() * speed
	if velocity.x > 0:
		sprite.flip_h = false  # Face right
	elif velocity.x < 0:
		sprite.flip_h = true   # Face left
	
	if sprite.animation == "walk" and velocity.length() == 0:
		sprite.animation = "idle";
		
	if sprite.animation == "idle" and self.velocity.length() != 0:
		sprite.animation = "walk"
	self.move_and_slide()
