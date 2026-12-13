extends CanvasLayer

func _on_start_pressed() -> void:
	Game.start_game()
	#Transition.fade_in()
	#await Transition.animplayer.animation_finished
	
	queue_free()
