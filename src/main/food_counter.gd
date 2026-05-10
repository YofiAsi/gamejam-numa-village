extends Label

func _process(_delta: float) -> void:
	self.text = "Food: %s" % Global.counters[Global.FOOD]
