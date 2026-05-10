extends Area2D
class_name OccupyComp

@onready var snap_location: Vector2 = $Marker2D.global_position

var is_occupied: bool = false
var occupant: Node2D

# Check if this component can accept a character
func can_accept_character() -> bool:
	return not is_occupied

# Snap a character to this node
func snap_character(character: Node2D):
	if can_accept_character():
		is_occupied = true
		occupant = character

# Release the occupant, if any
func release_character():
	if is_occupied:
		occupant = null
		is_occupied = false
