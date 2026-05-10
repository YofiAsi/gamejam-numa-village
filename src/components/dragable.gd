extends Area2D

var selected: bool = false
var mouse_offset: Vector2 = Vector2.ZERO
var origin_pos

@export var work_comp: WorkComp
@export var defend: DefendWork

func _process(_delta: float) -> void:
	if not selected:
		return
	
	follow_mouse()
	
func follow_mouse():
	self.get_parent().global_position = get_global_mouse_position() + mouse_offset
	
func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			if not origin_pos:
				origin_pos = self.get_parent().global_position
				if self.work_comp:
					self.work_comp.stop_working()
				if self.defend:
					self.defend.stop_attacking()
			mouse_offset = self.position - get_local_mouse_position()
			selected = true
			Global.is_dragging = true
		else:
			selected = false
			Global.is_dragging = false
			
			var surface_manager: SurfaceManager = self.get_parent().get_parent().get_parent()
			if not Geometry2D.is_point_in_polygon(get_global_mouse_position() + mouse_offset - surface_manager.global_position , surface_manager.drop_polygon.polygon):
				self.get_parent().global_position = origin_pos
				print("denied: ", get_global_mouse_position() + mouse_offset)
			
			origin_pos = null
			if self.work_comp:
				self.work_comp.search_work()
			if self.defend:
				self.defend.search_target()
			
		
	
