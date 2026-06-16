class_name Interaction extends RayCast3D

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		interact()

func interact():
	if is_colliding():
		var object = get_collider()
		if object.has_method("interact"):
			object.interact(PlayerManager.player)
