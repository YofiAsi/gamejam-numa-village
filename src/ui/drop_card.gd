extends Control

@export var charScene: PackedScene
@export var char_icon: CompressedTexture2D
@export var char_name: String

@export var wood_icon: CompressedTexture2D
@export var food_icon: CompressedTexture2D
@export var gem_icon: CompressedTexture2D

@export var wood_amount: int = 0
@export var food_amount: int = 0
@export var gem_amount: int = 0

@export var needed_lvl: int = 0

@onready var button: TextureButton = $VBoxContainer/Control/TextureButton
@onready var char_name_label: Label = $VBoxContainer/CharName
@onready var vbox: VBoxContainer = $VBoxContainer
@onready var sibling: Control = $VBoxContainer/Control

@onready var disable_texture: ColorRect = $VBoxContainer/Control/DisabledTexture
@onready var lock_icon: TextureRect = $VBoxContainer/Control/DisabledTexture/TextureRect

var single_price_item: PackedScene = preload("res://src/ui/single_item_price.tscn")
var button_position: Vector2

var is_locked: bool = true

func _ready():
	var new_price_tag: SinglePriceTag = null
	if wood_amount > 0:
		new_price_tag = single_price_item.instantiate()
		new_price_tag.amount = wood_amount
		new_price_tag.icon = wood_icon
		self.vbox.add_child(new_price_tag)
		self.vbox.move_child(new_price_tag, 0)
	
	if food_amount > 0:
		new_price_tag = single_price_item.instantiate()
		new_price_tag.amount = food_amount
		new_price_tag.icon = food_icon
		self.vbox.add_child(new_price_tag)
		self.vbox.move_child(new_price_tag, 0)
	
	if gem_amount > 0:
		new_price_tag = single_price_item.instantiate()
		new_price_tag.amount = gem_amount
		new_price_tag.icon = gem_icon
		self.vbox.add_child(new_price_tag)
		self.vbox.move_child(new_price_tag, 0)

	add_to_group("char")
	button.texture_normal = char_icon
	self.button_position = button.position
	self.char_name_label.text = self.char_name
	
func _process(_delta: float) -> void:
	if self.is_locked:
		if Global.curr_lvl >= needed_lvl:
			self.is_locked = false
			self.lock_icon.hide()
		else:
			return
	
	if self.can_afford():
		self.disable_texture.hide()
	else:
		self.disable_texture.show()
	
func can_afford() -> bool:
	return Global.counters[Global.WOOD] >= self.wood_amount\
	 and Global.counters[Global.FOOD] >= self.food_amount\
	 and Global.counters[Global.GEM] >= self.gem_amount

func _on_texture_button_villager_dropped() -> void:
	button.position = self.button_position
	Global.drop_villager.emit(charScene, wood_amount, food_amount, gem_amount)
