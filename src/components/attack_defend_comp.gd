extends Area2D
class_name DefendWork

@export var sprite: AnimationManager
@export var movement: MoveComp
@export var attack_comp: AttackComp
@export var is_enemy: bool = false
@export var attack_collision_shape: CollisionShape2D
@export var health_comp: HealthComp

@onready var parent: Node2D = self.get_parent()
@onready var search_timer: Timer = $SearchTimer
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var detect: Area2D = $Detect

var is_attacking: bool = false
var target: Node2D

func _ready() -> void:
	if self.is_enemy:
		self.search_timer.wait_time = 0.01 
	search_timer.start()
	self.collision_shape.shape = attack_collision_shape.shape
	
func stop_attacking() -> void:
	if self.target:
		self.target = null
		self.is_attacking = false
	
	self.sprite.play_animation("idle")

func search_target() -> void:
	var targets: Array[Node] = []
	if self.is_enemy:
		var surface_manager: SurfaceManager = self.get_parent().get_parent().get_parent()
		var manager: CharManager = surface_manager.enemies_manager if not self.is_enemy else surface_manager.villager_manager
		targets = manager.get_children()
	
	else:
		var areas: Array[Area2D] = detect.get_overlapping_areas()
		for single_area in areas:
			if not single_area.is_in_group("enemy"):
				continue
			if not single_area is HealthComp:
				continue
			targets.append(single_area.get_parent().get_parent())
	
	var target_node: Node2D = self.find_closest_target(targets)
	if not target_node:
		movement.stop()
		return
	
	self.target = target_node
	return
	
	

func _process(_delta: float) -> void:
	if not self.health_comp.is_alive():
		return
	
	self.collision_shape.transform = self.attack_collision_shape.transform
	
	if not self.target:
		if self.search_timer.is_stopped():
			self.sprite.play_animation("idle")
			self.search_timer.start()
		return
		
	if not self.target.is_alive():
		self.target = null
		self.is_attacking = false
		return
	
	if self.has_target_in_range():
		self.movement.stop()
		self.attack_comp.attack()
		return
	
	movement.move_to(self.get_target_position())

func has_target_in_range() -> bool:
	for area in self.get_overlapping_areas():
		if not area is HealthComp:
			continue
			
		var hp_comp: HealthComp = area
		
		if not hp_comp.is_alive():
			continue 
		
		if self.is_enemy and hp_comp.is_enemy:
			continue
		
		if not self.is_enemy and not hp_comp.is_enemy:
			continue
		
		return true
	
	return false

func get_target_position() -> Vector2:		
	var position_options = [self.target.global_position + Vector2(-15, 0), self.target.global_position + Vector2(+15, 0)]
	var target_position = position_options[0] \
		if position_options[0].distance_to(self.parent.global_position) < position_options[1].distance_to(self.parent.global_position) \
		else position_options[1]
	
	return target_position

func find_closest_target(target_nodes: Array) -> Node2D:
	var closest_node: Node2D = null
	var closest_distance: float = INF

	for node in target_nodes:
		if not node:
			continue

		var target_char: Character = node
		if not target_char.is_alive():
			continue
		
		var distance = target_char.global_position.distance_to(self.parent.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest_node = node
	
	return closest_node
