class_name EnemyAttackState extends State

@export_category("Variables")
@export_range(0.1, 2.0, 0.05, "or_greater") var max_timer: float = 1.0

@export_category("States")
@export var chase_state: State

var timer: float

# what happens when this state is initialized
func init() -> void:
	pass

# what happens when this state gets entered
func enter() -> void:
	timer = max_timer
	if state_machine.actor.movement_module:
		state_machine.actor.movement_module.clear_target()

# what happens when this state gets exited
func exit() -> void:
	pass

# what happens during the process in this state
func update(_delta: float) -> State:
	timer -= _delta
	if timer <= 0:
		return chase_state
	return null

# what happens during the physics process in this state
func physics_update(_delta: float) -> State:
	return null
