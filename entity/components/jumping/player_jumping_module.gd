class_name PlayerJumpingModule extends JumpingModule

func wants_to_jump() -> bool:
	return Input.is_action_pressed("jump")
