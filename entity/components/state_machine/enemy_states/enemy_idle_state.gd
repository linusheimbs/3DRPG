class_name EnemyIdleState extends State

@export_category("Variables")
@export_range(0.5, 10.0, 0.1, "or_less", "or_greater") var idle_timer_min_amount: float = 0.5
@export_range(0.5, 10.0, 0.1, "or_less", "or_greater") var idle_timer_max_amount: float = 2.5

@export_category("States")
@export var wander_state: State
@export var chase_state: State

var timer: float
var player_entered: bool = false

# what happens when this state is initialized
func init() -> void:
	if not state_machine.actor.movement_module:
		push_warning(
			"No movement module set on %s while entering state %s"
			% [state_machine.actor.get_path(), name]
		)
	if not state_machine.actor.detection_area:
		push_warning(
			"No detection area set on %s while entering state %s"
			% [state_machine.actor.get_path(), name]
		)
	else:
		state_machine.actor.detection_area.body_entered.connect(on_body_entered)

# what happens when this state gets entered
func enter() -> void:
	if state_machine.actor.movement_module:
		state_machine.actor.movement_module.clear_target()
	timer = randf_range(idle_timer_min_amount, idle_timer_max_amount)

# what happens when this state gets exited
func exit() -> void:
	player_entered = false

# what happens during the process in this state
func update(_delta: float) -> State:
	timer -= _delta
	if player_entered:
		return chase_state
	if timer <=0.0:
		return wander_state
	return null

# what happens during the physics process in this state
func physics_update(_delta: float) -> State:
	return null

func on_body_entered(body: Node) -> void:
	if body is Player:
		player_entered = true
