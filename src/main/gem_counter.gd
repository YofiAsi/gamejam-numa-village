extends Label

func _process(_delta: float) -> void:
	self.text = "Gem: %s" % Global.counters[Global.GEM]
