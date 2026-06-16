class_name HealthComponent extends Node

var health: int = 0

@export_range(0, 100, 1) var max_health: int = 100

signal death

func _ready() -> void:
	health = max_health

func change_health(amount: int):
	health -= amount
	health = clamp(health, 0, max_health)
	if health == 0:
		death.emit()
