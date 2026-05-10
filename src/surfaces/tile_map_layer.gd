extends TileMapLayer
class_name Surface

var wood_hex_positions: Array = []
@export var wood_hex_tile_id: int = 0

var children_array: Array

func _ready():
	call_deferred("get_children_array")

func get_children_array() -> void:
	self.children_array = []
	for child in get_children():
		self.children_array.append(child)
	
func get_group_array(group: String) -> Array:
	var new_array: Array = []
	for child in self.children_array:
		if child.is_in_group(group):
			new_array.append(child)
	
	return new_array
