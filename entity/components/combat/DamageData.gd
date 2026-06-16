class_name DamageData extends Resource

@export_group("Amount")
@export_range(0, 100, 1, "or_greater") var amount: int=10
@export_range(0.0, 1.0, 0.05) var min_amount: float=0.85
@export_range(1.0, 2.0, 0.05) var max_amount: float=1.15
@export_range(0.0, 1.0, 0.05) var crit_chance: float=0.1
@export_range(1.0, 2.0, 0.05, "or_greater") var crit_multiplier: float=1.5

@export_group("Effects")
@export_range(0, 100, 1, "or_greater") var knockback: int=10
