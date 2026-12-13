extends CanvasLayer

@onready var Sound: AudioStreamPlayer = $Sound

func _on_start_pressed() -> void:
	$Start.disabled = true
	Sound.play()
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	await Sound.finished

	Game.start_game()
	queue_free()
