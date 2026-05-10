extends Node2D
class_name WorkComp

@export var sprite: AnimationManager
@export var movement: MoveComp
@export var target_group: String
@export var work_time_cooldown: float

@onready var work_area: Area2D = $Area2D
@onready var parent = self.get_parent()
@onready var work_timer: Timer = $Timer

@export var texture_icon: CompressedTexture2D
@export var plus_animation: PackedScene

var is_working: bool = false
var working_hex: ResHex

func _ready() -> void:
	# this timer is just for wait a moment before going to work
	var timer = Timer.new()
	timer.wait_time = 0.5
	timer.one_shot = true
	timer.timeout.connect(search_work)
	timer.autostart = true
	add_child(timer)
	
func stop_working() -> void:
	self.work_timer.stop()
	if self.working_hex:
		self.working_hex.occupy_comp.release_character()
	
	if self.sprite.animation == "work":
		self.sprite.play_animation("idle")

func search_work() -> void:
	var surface_manager: SurfaceManager = self.get_parent().get_parent().get_parent()
	var work_node: ResHex = self.find_closest_node(surface_manager.hexes[self.target_group], self.target_group)
	
	if not work_node:
		movement.stop()
		return
	
	movement.move_to(work_node.occupy_comp.snap_location)
	self.work_area = work_node.occupy_comp
	self.working_hex = work_node
	work_node.occupy_comp.snap_character(self.get_parent())

func find_closest_node(target_nodes: Array, group_name: String) -> Node2D:
	var closest_node: Node2D = null
	var closest_distance: float = INF

	for node in target_nodes:
		if not node or not node is Node2D:
			continue
		
		var work_node: OccupyComp = node.occupy_comp
		
		if not work_node.is_in_group(group_name):
			continue

		if work_node.is_occupied:
			continue
		
		var distance = node.global_position.distance_to(self.parent.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest_node = node
	
	return closest_node


func _on_area_2d_area_entered(area: Area2D) -> void:
	if not area == self.work_area:
		return
	
	self.movement.stop()
	self.is_working = true
	self.work_timer.start(self.work_time_cooldown)
	self.sprite.play_animation("work")


func _on_timer_timeout() -> void: 
	Global.counters[self.target_group] += 1
	
	var new_ani: PlusAnim = plus_animation.instantiate()
	new_ani.new_texture = self.texture_icon
	self.add_child(new_ani)
