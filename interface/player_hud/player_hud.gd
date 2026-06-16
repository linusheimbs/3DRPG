extends CanvasLayer

@onready var progress_bar: TextureProgressBar = %ProgressBar

func _process(_delta: float) -> void:
	if PlayerManager.player:
		if PlayerManager.player.health_component:
			progress_bar.value = PlayerManager.player.health_component.health
			progress_bar.max_value = PlayerManager.player.health_component.max_health
