class_name Tripwire extends Area3D

signal triggered

func _ready() -> void:
	monitoring = true
	if not area_entered.is_connected(_on_area_entered):
		area_entered.connect(_on_area_entered)
	if not triggered.is_connected(_on_triggered):
		triggered.connect(_on_triggered)

func _on_triggered() -> void:
	await get_tree().process_frame
	queue_free()

func _on_area_entered(_area: Area3D) -> void:
	triggered.emit()
