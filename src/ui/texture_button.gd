extends TextureButton

# Signal to notify when a villager is dropped
signal villager_dropped(position: Vector2)

# Original position of the UI sprite
var original_position: Vector2
var dragging = false

func _gui_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if not dragging:
				AudioManager.char_select.play()
			dragging = true
		else:
			dragging = false
			drop_villager()

func _process(_delta):
	if dragging:
		# Follow the mouse position
		self.global_position = get_global_mouse_position() - Vector2.ONE * 50

func drop_villager():
	villager_dropped.emit()
