extends Control

var single_price_item: PackedScene = preload("res://src/ui/single_item_price.tscn")

@onready var vbox: VBoxContainer = $VBoxContainer
@onready var disable_texture: ColorRect = $VBoxContainer/Button/DisabledTexture
@onready var key_texture: TextureRect = $VBoxContainer/Button/TextureRect
@onready var button: Button = $VBoxContainer/Button

@onready var wood_price_control: SinglePriceTag = $VBoxContainer/WoodPrice
@onready var food_price_control: SinglePriceTag = $VBoxContainer/FoodPrice
@onready var gem_price_control: SinglePriceTag = $VBoxContainer/GemPrice

@export var wood_icon: CompressedTexture2D
@export var food_icon: CompressedTexture2D
@export var gem_icon: CompressedTexture2D

@export var key_icon: Array
@export var key_price: Array

var curr_price: Dictionary

func update_price(i) -> void:
	if key_price[i]["wood_hex"] > 0:
		wood_price_control.update(wood_icon, key_price[i]["wood_hex"])
		wood_price_control.show()
	else:
		wood_price_control.hide()
	
	if key_price[i]["food_hex"] > 0:
		food_price_control.update(food_icon, key_price[i]["food_hex"])
		food_price_control.show()
	else:
		food_price_control.hide()
	
	if key_price[i]["gem_hex"] > 0:
		gem_price_control.update(gem_icon, key_price[i]["gem_hex"])
		gem_price_control.show()
	else:
		gem_price_control.hide()

func _ready() -> void:
	Global.lvl_up_signal.connect(on_lvl_up)
	
	self.button.disabled = true
	update_price(0)
	
	self.curr_price = key_price[0]
	self.key_texture.texture = self.key_icon[0]
	
func _process(_delta: float) -> void:	
	if self.can_afford():
		if Global.first_afford:
			Global.first_afford = false
			Global.first_afford_signal.emit()
		
		self.disable_texture.hide()
		self.button.disabled = false
	else:
		self.disable_texture.show()
		self.button.disabled = true
	
func can_afford() -> bool:
	return Global.counters[Global.WOOD] >= self.curr_price["wood_hex"]\
	 and Global.counters[Global.FOOD] >= self.curr_price["food_hex"]\
	 and Global.counters[Global.GEM] >= self.curr_price["gem_hex"]

func on_lvl_up(new_lvl: int) -> void:
	if new_lvl == 3:
		self.queue_free()
		return
	
	update_price(new_lvl)
	self.curr_price = key_price[new_lvl]
	self.key_texture.texture = self.key_icon[new_lvl]

func _on_button_pressed() -> void:
	if Global.first_key: 
		Global.first_key = false
		Global.first_key_signal.emit()
	
	Global.pay(self.curr_price["wood_hex"], self.curr_price["food_hex"] ,self.curr_price["gem_hex"])
	Global.level_up()
