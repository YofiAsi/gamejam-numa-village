extends CanvasLayer

@onready var step1: Control = $Step1
@onready var buy_key: Control = $BuyKey
@onready var scroll: Control = $Scroll
@onready var lvl1: Control = $Lvl1
@onready var lvl3: Control = $Lvl3
@onready var enemies: Control = $Enemies
@onready var good_luck: Control = $GoodLuck

var lvl1_shown: bool = false
var lvl3_shown: bool = false

func _ready() -> void:
	Global.first_drop_signal.connect(first_drop)
	Global.first_afford_signal.connect(first_afford)
	Global.first_key_signal.connect(first_key)
	Global.first_scroll_signal.connect(first_scroll)
	Global.first_lvl3_signal.connect(first_lvl3)
	
func first_drop() -> void:
	step1.hide()
	lvl1.hide()
	
	if lvl1_shown:
		var timer: Timer = Timer.new()
		timer.autostart = true
		timer.one_shot = true
		timer.wait_time = 3
		timer.timeout.connect(pelolin1)
		self.add_child(timer)

func first_afford() -> void:
	buy_key.show()

func first_key() -> void:
	buy_key.hide()
	scroll.show()

func first_scroll() -> void:
	if scroll:
		scroll.hide()
		
	if not lvl1_shown:
		Global.first_drop = true
		lvl1_shown = true
		
		var timer: Timer = Timer.new()
		timer.autostart = true
		timer.one_shot = true
		timer.timeout.connect(func a(): lvl1.show())
		self.add_child(timer)
		#lvl1.show()
		
	lvl3.hide()

func first_lvl3() -> void:
	lvl3.show()
	lvl3_shown = true
	Global.first_scroll = true

func pelolin1() -> void:
	enemies.show()
	
	var timer: Timer = Timer.new()
	timer.autostart = true
	timer.one_shot = true
	timer.wait_time = 2
	timer.timeout.connect(pelolin2)
	self.add_child(timer)

func pelolin2() -> void:
	enemies.hide()
	good_luck.show()
	
	var timer: Timer = Timer.new()
	timer.autostart = true
	timer.one_shot = true
	timer.wait_time = 2
	timer.timeout.connect(func b(): good_luck.hide())
	
	Global.start_enemies.emit()
	
	self.add_child(timer)
