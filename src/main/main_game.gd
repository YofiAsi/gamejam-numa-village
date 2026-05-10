extends Node2D
class_name MainGame

enum Layers {
	HIGH,
	TOP,
	MID,
	BOT
}

@onready var camera: Camera = $Camera2D
@onready var background_manager: BackgroundManager = $Background
@onready var scroll_timer: Timer = $ScrollTimer
@onready var tutorial: CanvasLayer = $Tutorial
@onready var canvas_layer: CanvasLayer = $CanvasLayer

@onready var layer0: SurfaceManager = $Layer0
@onready var layer1: SurfaceManager = $Layer1
@onready var layer2: SurfaceManager = $Layer2
@onready var layer3: SurfaceManager = $Layer3

@onready var layers: Dictionary = {
	Layers.HIGH: layer0,
	Layers.TOP: layer1,
	Layers.MID: layer2,
	Layers.BOT: layer3,
}

var curr_layer: Layers = Layers.TOP

func _ready() -> void:
	Global.camera = camera
	Global.drop_villager.connect(on_drop_villager)
	Global.start_enemies.connect(start_that_shit)
	
func on_drop_villager(char_scene: PackedScene, wood, food, gem) -> void:
	var char_position: Vector2 = get_global_mouse_position()
	var layer: SurfaceManager = self.layers[self.curr_layer]
	#layer.drop_villager(char_scene, (char_position / camera.zoom) + camera.position)
	layer.drop_villager(char_scene, char_position, wood, food, gem)
	print_debug("asked to drop at ", char_position)
	
	if Global.first_drop:
		Global.first_drop_signal.emit()
		Global.first_drop = false

func start_that_shit():
	layer1.start_spawning()
	layer2.start_spawning()
	layer3.start_spawning()

func get_total_villagers() -> int:
	return layer1.villager_manager.get_child_count()\
	 + layer2.villager_manager.get_child_count()\
	 + layer3.villager_manager.get_child_count()

func go_to_credits() -> void:
	self.curr_layer = 0
	camera.current_index = self.curr_layer
	camera.progress = 0.0
	self.background_manager.update_background_colors(self.curr_layer)
	AudioManager.scroll.play()
	
	self.tutorial.hide()
	self.canvas_layer.hide()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if not self.scroll_timer.is_stopped():
			return
		
		# Handle mouse wheel up (move to the previous position)
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.is_pressed():
			if self.curr_layer > Global.unlocked_surfaces[Global.curr_lvl][0]:
				if Global.first_scroll:
					Global.first_scroll = false
					Global.first_scroll_signal.emit()
					
				self.curr_layer -= 1
				camera.current_index = self.curr_layer
				camera.progress = 0.0
				self.scroll_timer.start()
				self.background_manager.update_background_colors(self.curr_layer)
				AudioManager.scroll.play()

		# Handle mouse wheel down (move to the next position)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.is_pressed():
			if self.curr_layer < Global.unlocked_surfaces[Global.curr_lvl][1]:
				if Global.first_scroll:
					Global.first_scroll = false
					Global.first_scroll_signal.emit()
				
				self.curr_layer += 1
				camera.current_index = self.curr_layer
				camera.progress = 0.0
				self.scroll_timer.start()
				self.background_manager.update_background_colors(self.curr_layer)
				AudioManager.scroll.play()
		
		if self.curr_layer == 0:
			self.tutorial.hide()
			self.canvas_layer.hide()
		else:
			self.tutorial.show()
			self.canvas_layer.show()
			
		
		
func _process(_delta: float) -> void:
	Global.villager_count = get_total_villagers()
	Global.calculate_difficulty()
