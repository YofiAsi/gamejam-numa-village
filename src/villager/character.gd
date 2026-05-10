extends CharacterBody2D
class_name Character

@export var health_comp: HealthComp
@export var char_name: String
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var remove_timer: Timer = Timer.new()
var dead: bool = false

func _ready() -> void:
	remove_timer.wait_time = 5
	remove_timer.autostart = false
	remove_timer.one_shot = true
	remove_timer.timeout.connect(on_remove_timer_timeout)
	self.add_child(remove_timer)
	

func is_alive() -> bool:
	if not health_comp:
		return false         
	
	return self.health_comp.is_alive()
	
func _process(_delta: float) -> void:
	if self.is_alive():
		return
	
	if self.dead:
		return
	
	print_debug("timer started")
	self.dead = true
	self.collision_shape.disabled = true
	self.remove_timer.start()

func on_remove_timer_timeout() -> void:
	print_debug("timer ended")
	self.queue_free()
