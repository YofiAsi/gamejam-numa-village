extends Area2D
class_name AttackComp

@export var base_damage: float
@export var attack_speed: float
@export var sprite: AnimationManager
@export var is_enemy: bool
@export var enable_time: float

@onready var attack_timer: Timer = $AttackSpeedTimer
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var collision_disable_timer: Timer = $CollisionDisable
@onready var collision_enable_timer: Timer = $CollisionEnable

func _ready() -> void:
	attack_timer.wait_time = self.attack_speed
	attack_timer.one_shot = true
	attack_timer.stop()
	
	collision_enable_timer.wait_time = enable_time

func get_damage() -> float:
	return self.base_damage

func attack() -> void:
	if not self.attack_timer.is_stopped():
		return
	
	self.sprite.play_animation("attack")
	collision_enable_timer.start()
	self.attack_timer.start()

func _on_collision_disable_timeout() -> void:
	self.collision_shape.disabled = true


func _on_collision_enable_timeout() -> void:
	self.collision_disable_timer.start()
	self.collision_shape.disabled = false
	
