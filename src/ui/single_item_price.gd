extends HBoxContainer
class_name SinglePriceTag

var icon: CompressedTexture2D
var amount: int

@onready var item_icon: TextureRect = $ItemIcon
@onready var amount_label: Label = $Amount

func update(new_icon, new_amount) -> void:
	item_icon.texture = new_icon
	self.amount_label.text = str(new_amount)

func _ready() -> void:
	item_icon.texture = self.icon
	self.amount_label.text = str(self.amount)
