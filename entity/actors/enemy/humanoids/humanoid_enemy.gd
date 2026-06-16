class_name HumanoidEnemy extends Enemy

func _ready() -> void:
	super()

func _process(delta: float) -> void:
	super(delta)

func on_getting_hit(damage_data: DamageData) -> void:
	super(damage_data)

func on_death():
	queue_free()
