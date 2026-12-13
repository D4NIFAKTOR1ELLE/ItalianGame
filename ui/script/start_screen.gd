extends CanvasLayer

@onready var Sound: AudioStreamPlayer = $Sound

func _on_start_pressed() -> void:
	Sound.play()
	await Sound.finished
	Game.start_game()
	#Transition.fade_in()
	#await Transition.animplayer.animation_finished
	
	queue_free()
