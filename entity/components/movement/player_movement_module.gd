class_name PlayerMovementModule extends MovementModule

func get_move_vector() -> Vector2:
	var x = Input.get_action_strength("right") - Input.get_action_strength("left")
	var y = Input.get_action_strength("backward") - Input.get_action_strength("forward")

	return Vector2(x, y).normalized()
