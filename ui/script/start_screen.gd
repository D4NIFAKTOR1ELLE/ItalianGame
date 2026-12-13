extends CanvasLayer

func _on_start_pressed() -> void:
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	
	Game.start_game()
	queue_free()
