class_name Enemy extends MoveableCharacter

@export var state_machine: StateMachine
@export var detection_area: Area3D

var player: Player

func _ready() -> void:
	super()
	if not movement_module:
		push_warning("No movement module set on %s" % get_path())
	else:
		movement_module.init(self)
	if not state_machine:
		push_warning("No state machine set on %s" % get_path())
	else:
		state_machine.init(self)
	player = PlayerManager.player

func _process(delta: float) -> void:
	super(delta)

func on_getting_hit(damage_data: DamageData) -> void:
	super(damage_data)
	knockback_velocity = -transform.basis.z * damage_data.knockback

func on_death():
	queue_free()
