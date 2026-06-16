class_name EnemyChaseState extends State

@export_category("Variables")
@export_range(25.0, 100.0, 0.5, "or_greater") var max_chase_distance: float = 50.0
@export_range(0.0, 5.0, 0.01, "or_greater") var attack_range: float = 2.0

@export_category("States")
@export var idle_state: State
@export var attack_state: State


# what happens when this state is initialized
func init() -> void:
	pass

# what happens when this state gets entered
func enter() -> void:
	pass

# what happens when this state gets exited
func exit() -> void:
	pass

# what happens during the process in this state
func update(_delta: float) -> State:
	var player_position: Vector3 = PlayerManager.player.global_position
	var dist: float = state_machine.actor.global_position.distance_to(player_position)
	if dist <= attack_range:
		return attack_state
	if dist >= max_chase_distance:
		return idle_state
	state_machine.actor.movement_module.change_target(player_position)
	return null

# what happens during the physics process in this state
func physics_update(_delta: float) -> State:
	return null
