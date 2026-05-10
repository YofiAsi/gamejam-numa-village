extends Node2D
class_name SurfaceManager

@onready var tilemap: Surface = $TileMapLayer
@onready var villager_manager: VillagerManager = $VillagerManager
@onready var enemies_manager = $EnemiesManager
@onready var drop_polygon: Polygon2D = $Polygon2D

@export var layer_number: int
@export var enemies: Array[PackedScene]
@export var max_enemies: Array[int]
@export var spawn_rate: Array[float]

@onready var path: Path2D = $Path2D
@onready var follow: PathFollow2D = $Path2D/PathFollow2D
@onready var spawn_timer: Timer = $SpawnTimer

var hexes: Dictionary = {
	Global.WOOD: [],
	Global.GEM: [],
	Global.FOOD: []
}

func _ready():
	call_deferred("update_hexes")
	
func start_spawning() -> void:
	self.spawn_timer.start()

func update_hexes():
	for key in self.hexes.keys():
		self.hexes[key] = tilemap.get_group_array(key)

func drop_villager(scene: PackedScene, drop_position: Vector2, wood: int, food: int, gem: int):
	if not Geometry2D.is_point_in_polygon(drop_position - self.global_position, self.drop_polygon.polygon):
		return
	var new_scene: Character = scene.instantiate()
	new_scene.global_position = drop_position
	
	Global.pay(wood, food, gem)
	AudioManager.play_character(new_scene.char_name)
	
	self.villager_manager.add(new_scene)

func pick_random_position() -> Vector2:
	self.follow.progress_ratio = randf()
	return self.follow.global_position

func spawn_enemy() -> void:
	var new_enemy_node: Character = enemies.pick_random().instantiate()
	new_enemy_node.global_position = self.pick_random_position()
	
	self.enemies_manager.add_child(new_enemy_node)
	
func _on_spawn_timer_timeout() -> void:
	self.spawn_timer.start(self.spawn_rate[Global.difficulty_level])
	
	if enemies_manager.get_child_count() >= self.max_enemies[Global.difficulty_level]:
		return
	
	self.spawn_enemy()
