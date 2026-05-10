extends Node
class_name CharManager

func add(node: Character) -> void:
	print("node added at position ", node.global_position)
	self.add_child(node)
