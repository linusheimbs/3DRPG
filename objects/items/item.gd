class_name Item extends Node3D

var item_data: ItemData
var visual_instance: Node3D
var user: MoveableCharacter

func init(data: ItemData, p_user: MoveableCharacter) -> void:
	item_data = data
	user = p_user
	_spawn_visual()

func primary_use(_ctx: ItemUseContext) -> void:
	pass

func secondary_use(_ctx: ItemUseContext) -> void:
	pass

func _spawn_visual() -> void:
	if item_data == null:
		return

	if item_data.item_model == null:
		return

	visual_instance = item_data.item_model.instantiate()
	add_child(visual_instance)
