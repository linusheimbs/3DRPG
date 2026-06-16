class_name StateMachine extends Node

var states: Array[State]
var prev_state: State
var current_state: State
var actor: MoveableCharacter

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED

func init(p_actor: MoveableCharacter) -> void:
	for child in get_children():
		if child is State:
			states.append(child)
			actor = p_actor
			child.state_machine = self
			child.init()
	if states.size() == 0:
		return

	change_state(states[0])
	process_mode = Node.PROCESS_MODE_INHERIT

func _process(delta: float) -> void:
	change_state(current_state.update(delta))

func _physics_process(delta: float) -> void:
	change_state(current_state.physics_update(delta))

func change_state(new_state: State) -> void:
	if new_state == null or new_state == current_state:
		return

	if current_state:
		current_state.exit()

	prev_state = current_state
	current_state = new_state
	current_state.enter()
