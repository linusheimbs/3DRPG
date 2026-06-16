class_name AttackComponent extends Area3D

@export var base_damage_data: DamageData
@export var team_id: Team.ID=Team.ID.NEUTRAL

func _on_area_entered(area: Area3D) -> void:
	if area is HitBoxComponent:
		if area.team_id == team_id:
			return
		area.hit(build_damage_event())

func build_damage_event() -> DamageData:
	var damage_data: DamageData
	if not base_damage_data:
		damage_data = DamageData.new()
	else:
		damage_data = base_damage_data.duplicate(true)
	var min_amount: int = max(
		1, floori(damage_data.amount * damage_data.min_amount)
	)
	var max_amount: int = max(
		1, ceili(damage_data.amount * damage_data.max_amount)
	)
	damage_data.amount = randi_range(min_amount, max_amount)
	if randf() < damage_data.crit_chance:
		damage_data.amount = roundi(damage_data.amount*damage_data.crit_multiplier)
	return damage_data
