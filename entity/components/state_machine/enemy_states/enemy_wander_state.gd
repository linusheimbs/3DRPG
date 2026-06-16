class_name WanderIdleState extends State

@export_category("States")
@export var idle_state: State
@export var chase_state: State

var original_position: Vector3 = Vector3.ZERO
var target_position: Vector3 = Vector3.ZERO
var player_entered: bool = false
var timer: float = 10.0

# what happens when this state is initialized
func init() -> void:
	if state_machine.actor.detection_area:
		state_machine.actor.detection_area.body_entered.connect(on_body_entered)
	original_position = state_machine.actor.global_position

# what happens when this state gets entered
func enter() -> void:
	if state_machine.actor.movement_module:
		target_position = get_random_point_in_radius()
		state_machine.actor.movement_module.change_target(target_position)

# what happens when this state gets exited
func exit() -> void:
	player_entered = false
	timer = 10.0

# what happens during the process in this state
func update(_delta: float) -> State:
	if player_entered:
		if chase_state:
			return chase_state
	var dist: float = state_machine.actor.global_position.distance_to(target_position)
	timer -= _delta
	if dist <=1.0 or timer <= 0.0:
		if idle_state:
			return idle_state
	return null

# what happens during the physics process in this state
func physics_update(_delta: float) -> State:
	return null

func on_body_entered(body: Node) -> void:
	if body is Player:
		player_entered = true

func get_random_point_in_radius() -> Vector3:
	var shape: Shape3D= state_machine.actor.detection_area.get_node("CollisionShape3D").shape

	var radius:float = 5.0
	if shape is SphereShape3D:
		radius = shape.radius

	var random_offset := Vector3(
		randf_range(-1.0, 1.0),
		0,
		randf_range(-1.0, 1.0)
	).normalized() * randf_range(0.0, radius)

	return original_position + random_offset
