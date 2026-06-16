extends Control

@export var crosshair_size: float = 15.0
@export var thickness: float = 2.0
@export var color: Color = Color.LIME_GREEN

func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw():
	var center = get_viewport_rect().size * 0.5

	draw_line(center + Vector2(-crosshair_size, 0), center + Vector2(crosshair_size, 0), color, thickness)
	draw_line(center + Vector2(0, -crosshair_size), center + Vector2(0, crosshair_size), color, thickness)

func _process(_delta):
	queue_redraw()
