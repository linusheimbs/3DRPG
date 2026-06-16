class_name WorldItem extends Node3D

@export var item_data: ItemData

func interact(player: Player) -> void:
	if player.inventory:
		if player.inventory.add_item(item_data):
			queue_free()

var visual_instance: Node3D

func _ready() -> void:
	_spawn_visual()

func _spawn_visual() -> void:
	if item_data == null:
		return

	if item_data.item_model == null:
		return

	visual_instance = item_data.item_model.instantiate()
	add_child(visual_instance)

	# optional: center it nicely
	if visual_instance is Node3D:
		visual_instance.position = Vector3.ZERO
