class_name Player extends MoveableCharacter

func _ready() -> void:
	super()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	PlayerManager.player = self

func _process(delta: float) -> void:
	super(delta)

func _physics_process(delta: float) -> void:
	super(delta)

func sprint() -> bool:
	return Input.is_action_pressed("sprint")

func use_item() -> bool:
	return Input.is_action_just_pressed("primary_action")

func on_getting_hit(damage_data: DamageData) -> void:
	super(damage_data)

func on_death():
	print("Player died")
	set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
