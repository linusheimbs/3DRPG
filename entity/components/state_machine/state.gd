class_name State extends Node

var state_machine: StateMachine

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
	return null

# what happens during the physics process in this state
func physics_update(_delta: float) -> State:
	return null
