class_name EnemyMovementModule extends MovementModule

@export var nav_agent: NavigationAgent3D

var owner_node: MoveableCharacter
var target: Vector3 = Vector3.ZERO

func init(new_owner: MoveableCharacter) -> void:
	owner_node = new_owner
	target = owner_node.global_position

func change_target(new_target: Vector3) -> void:
	target = new_target

func clear_target() -> void:
	if owner_node:
		target = owner_node.global_position

func get_move_vector() -> Vector2:
	if not owner_node:
		return Vector2.ZERO
	if Vector2(target.x, target.z).distance_to(Vector2(owner_node.global_position.x,
			owner_node.global_position.z)) < 1.0:
		return Vector2.ZERO

	var direction: Vector2
	if nav_agent:
		nav_agent.target_position = target
		var next_pos: Vector3 = nav_agent.get_next_path_position()
		direction = Vector2(next_pos.x - owner_node.global_position.x,
				next_pos.z - owner_node.global_position.z).normalized()
	else:
		direction = Vector2(target.x - owner_node.global_position.x,
				target.z - owner_node.global_position.z).normalized()
	return direction
