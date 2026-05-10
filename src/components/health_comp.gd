extends Area2D
class_name HealthComp

@export var MAX_HEALTH: float
@export var sprite: AnimationManager
@export var movement_comp: MoveComp
@export var work_comp: WorkComp
@export var is_enemy: bool

@onready var inv_timer: Timer = $InvTimer
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var curr_hp: float

func _ready() -> void:
	self.curr_hp = self.MAX_HEALTH

func _process(_delta: float) -> void:
	if not self.inv_timer.is_stopped():
		return
	
	if not self.has_overlapping_areas():
		return
		
	if not self.is_alive():
		return
	
	for area in self.get_overlapping_areas():
		if not area.is_in_group("attack"):
			continue
			
		var attack: AttackComp = area
		
		if self.is_enemy and attack.is_enemy:
			continue
		
		if not self.is_enemy and not attack.is_enemy:
			continue
		
		self.hurt(attack.get_damage())

func hurt(damage: float):
	self.curr_hp = clampf(self.curr_hp - damage, 0.0, self.MAX_HEALTH)
	self.sprite.play_animation("hit")
	
	self.inv_timer.start()
	
	if self.curr_hp <= 0.0:
		self.death()
		return
	
func death() -> void:
	if self.movement_comp:
		self.movement_comp.stop()
		self.movement_comp.set_process(false)
	
	if self.work_comp:
		self.work_comp.stop_working()
	
	self.sprite.play_animation("die")
	

func is_alive() -> bool:
	return self.curr_hp > 0
