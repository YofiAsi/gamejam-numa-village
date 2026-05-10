extends Node

@warning_ignore("unused_signal")
signal drop_villager(packedScene: PackedScene, wood: int, food: int, gem: int)
@warning_ignore("unused_signal")
signal lvl_up_signal(new_lvl: int)
@warning_ignore("unused_signal")
signal first_drop_signal()
@warning_ignore("unused_signal")
signal first_lvl_up_signal()
@warning_ignore("unused_signal")
signal first_afford_signal()
@warning_ignore("unused_signal")
signal first_key_signal()
@warning_ignore("unused_signal")
signal first_scroll_signal()
@warning_ignore("unused_signal")
signal first_lvl3_signal()
@warning_ignore("unused_signal")
signal start_enemies()

var curr_lvl: int = 0
var difficulty_level: int = 1
var villager_count: int = 0

var first_drop: bool = true
var first_lvl_up: bool = true
var first_afford: bool = true
var first_key: bool = true
var first_scroll: bool = true

var camera: Camera2D
var is_dragging: bool = false

const INIT_RES = {
	WOOD: 20,
	GEM: 0,
	FOOD: 10,
}

var counters = {
	WOOD: 20000,
	GEM: 10000,
	FOOD: 10000,
}

var unlocked_surfaces = {
	0: [1,1],
	1: [1,2],
	2: [1,3],
	3: [0,3]
}

func pay(wood: int, food: int, gem: int) -> void:
	self.counters[WOOD] -= wood
	self.counters[FOOD] -= food
	self.counters[GEM] -= gem

func reset_area() -> void:
	self.last_area_hovered = null

const WOOD = "wood_hex"
const GEM = "gem_hex"
const FOOD = "food_hex"

func level_up() -> void:
	if self.first_lvl_up:
		self.first_lvl_up = false
		self.first_lvl_up_signal.emit()
	
	self.curr_lvl += 1
	print_debug("lvl up to ", self.curr_lvl)
	self.lvl_up_signal.emit(self.curr_lvl)
	
	if self.curr_lvl == 3:
		first_lvl3_signal.emit()
		
		

func calculate_difficulty():
	# Base difficulty range per player level
	var base_difficulty = {
		0: 0,
		1: 0,  # Player level 1 starts at difficulty 0
		2: 4,  # Player level 2 starts at difficulty 4
		3: 6   # Player level 3 starts at difficulty 6
	}
	
	# Max villagers allowed per player level
	var max_villagers = {
		0: 0,
		1: 30,  # Up to 5 villagers for player level 1
		2: 60 , # Up to 10 villagers for player level 2
		3: 80  # Up to 15 villagers for player level 3
	}

	# Calculate villager percentage within the current player level
	var villager_percentage = float(villager_count) / max_villagers[curr_lvl]
	villager_percentage = clampf(villager_percentage, 0.0, 1.0)  # Clamp between 0 and 1
	
	# Map villager percentage to a difficulty adjustment
	var difficulty_adjustment = int(villager_percentage * 3)  # 3 extra levels per range
	
	# Calculate final difficulty
	difficulty_level = base_difficulty[curr_lvl] + difficulty_adjustment
	difficulty_level = clampi(difficulty_level, 0, 7)  # Clamp between 0 and 7

	#print("Player Level: ", curr_lvl, ", Villagers: ", villager_count, ", Difficulty: ", difficulty_level)

func reset() -> void:
	curr_lvl = 0
	difficulty_level = 1
	villager_count = 0

	first_drop = true
	first_lvl_up = true
	first_afford = true
	first_key = true
	first_scroll = true

	is_dragging = false
	
	counters[WOOD] = INIT_RES[WOOD]
	counters[FOOD] = INIT_RES[FOOD]
	counters[GEM] = INIT_RES[GEM]
