class_name FPCamera extends Node3D

@export_range(0.0, 1.0, 0.01) var sensitivity: float = 0.12

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		get_parent().rotate_y(-event.relative.x * sensitivity * 0.01)
		rotate_x(-event.relative.y * sensitivity * 0.01)
		rotation.x = clamp(rotation.x, deg_to_rad(-89), deg_to_rad(89))
