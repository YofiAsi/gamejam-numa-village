extends AnimatedSprite2D
class_name AnimationManager

@export var health_comp: HealthComp
@export var attack_comp: AttackComp

func manager_flip_h(to_flip: bool) -> void:
	self.flip_h = to_flip
	if health_comp:
		var x_val = health_comp.collision_shape.position.x
		health_comp.collision_shape.position.x = abs(x_val) * (-1 if to_flip else 1)
	if attack_comp:
		var x_val = attack_comp.collision_shape.position.x
		attack_comp.collision_shape.position.x = abs(x_val) * (-1 if to_flip else 1)

func play_animation(animation_name: String) -> void:
	if self.animation == "die":
		return
		
	if animation_name == "die":
		self.play(animation_name)
		return
	
	if self.animation == "attack" and self.is_playing():
		return
		
	self.play(animation_name)

func _process(_delta: float) -> void:
	if self.is_playing():
		return
	
	if self.animation != "die":
		self.play("idle")
