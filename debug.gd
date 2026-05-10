extends Node2D

# Position of the debug point
var debug_point: Vector2 = Vector2.ZERO
var point_color: Color = Color.RED  # Color of the point
var point_size: float = 4.0  # Size of the point

# Called when the node is ready
func _ready():
	queue_redraw()  # Force a redraw when the node is initialized

# Called every frame to draw the debug point
func _draw():
	# Draw a small circle as the debug point
	draw_circle(debug_point, point_size, point_color)

# Update the point's position and redraw
func set_debug_point(position: Vector2):
	debug_point = position
	queue_redraw()  # Redraw the node
