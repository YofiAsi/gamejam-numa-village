extends HBoxContainer

@onready var wood_counter: Label = $WoodCounter/Label
@onready var food_counter: Label = $FoodCounter/Label
@onready var gem_counter: Label = $GemCounter/Label

func _process(_delta: float) -> void:
	self.wood_counter.text = str(Global.counters["wood_hex"])
	self.food_counter.text = str(Global.counters["food_hex"])
	self.gem_counter .text = str(Global.counters["gem_hex"])
