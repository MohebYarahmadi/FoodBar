extends Control

class_name CookBar


@onready var texture_progress_bar: TextureProgressBar = $TextureProgressBar


func cook_item(time: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(
		texture_progress_bar,
		"value",
		1.0,
		time
	)
	tween.finished.connect(SignalHub.emit_on_coock_completed)


func reset_bar() -> void:
	texture_progress_bar.value = 0
