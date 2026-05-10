extends Node2D
class_name BackgroundManager

@onready var shader_material: ShaderMaterial = $CanvasLayer/TextureRect.material
@export var curve: Curve

var target_color0: Color
var target_color1: Color
var current_color0: Color
var current_color1: Color
var transition_speed: float = 0.3
 # Adjust speed as needed
var progress: float = 0.0

func _ready() -> void:
	shader_material.set_shader_parameter("color0", Color(0.20, 0.30, 0.60, 1.0)) # Light blue
	shader_material.set_shader_parameter("color1", Color(0.10, 0.20, 0.50, 1.0)) # Deeper blue
	
	self.current_color0 = shader_material.get_shader_parameter("color0")
	self.current_color1 = shader_material.get_shader_parameter("color1")
	
	target_color0 = self.current_color0
	target_color1 = self.current_color1

func update_background_colors(depth):
	self.progress = 0.0
	
	if depth == 0: # Surface Level (Sky)
		target_color0 = Color(0.53, 0.81, 0.92, 1.0) # Light blue
		target_color1 = Color(0.27, 0.58, 0.80, 1.0) # Deeper blue
	elif depth == 1: # Surface Level (Sky)
		target_color0 = Color(0.20, 0.30, 0.60, 1.0) # Brighter blue for the sky
		target_color1 = Color(0.10, 0.20, 0.50, 1.0) # Deep blue
	elif depth == 2: # Mid Level (Brown Cave)
		target_color0 = Color(0.36, 0.25, 0.20, 1.0) # Dark brown
		target_color1 = Color(0.54, 0.40, 0.33, 1.0) # Soft brown
	elif depth == 3: # Deep Level (Gems/Magic)
		target_color0 = Color(0.22, 0.12, 0.44, 1.0) # Deep purple
		target_color1 = Color(0.49, 0.21, 0.78, 1.0) # Glowing violet
		

func _process(delta):
	self.progress += transition_speed * delta
	self.progress = clamp(progress, 0.0, 1.0)
	var t = curve.sample(progress)
	
	# Smoothly interpolate the current colors toward the target colors
	current_color0 = current_color0.lerp(target_color0, t)
	current_color1 = current_color1.lerp(target_color1, t)

	# Update the shader with the interpolated colors
	shader_material.set_shader_parameter("color0", current_color0)
	shader_material.set_shader_parameter("color1", current_color1)
