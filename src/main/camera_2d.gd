extends Camera2D
class_name Camera

# Define the fixed camera positions
@export var positions: Array[Vector2] = [Vector2(0, -1080) ,Vector2(0, 0), Vector2(0, 1080), Vector2(0, 2160)]
@export var transition_speed: float = 1.0  # Speed of the smooth transition
@export var curve: Curve

@onready var shaker: ShakerComponent2D = $ShakerComponent2D

var current_index: int = 1  # Tracks the current position index
var target_position: Vector2 = Vector2.ZERO  # Where the camera is moving to
var progress: float = 0.0

func _ready():
	# Initialize the target position to the first position
	target_position = positions[current_index]
	self.global_position = target_position  # Start at the first position
	
	Global.lvl_up_signal.connect(shake_it)
 
func shake_it(_lvl) -> void:
	shaker.play_shake()
	AudioManager.unlock.play()

func _process(delta: float) -> void:
	target_position = positions[current_index]
	
	# Smoothly move the camera towards the target position
	self.progress += transition_speed * delta
	self.progress = clamp(progress, 0.0, 1.0)
	var t = curve.sample(progress)
	
	self.global_position = self.global_position.lerp(target_position, t)
	
	if self.progress >= 1.0:
			self.progress = 0.0
