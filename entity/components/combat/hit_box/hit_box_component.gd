class_name HitBoxComponent extends Area3D

signal got_hit(damage_data: DamageData)

@export var team_id: Team.ID=Team.ID.NEUTRAL

func hit(damage_data: DamageData) -> void:
	got_hit.emit(damage_data)
