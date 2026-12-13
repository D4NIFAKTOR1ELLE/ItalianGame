extends CanvasLayer

func _ready() -> void:
	$RichTextLabel.append_text("FINAL SCORE: %s" % Game.score)
	if Game.score >= 2000:
		$RichTextLabel.append_text("\n[font_size=50][color=yellow]Golden Onion[/color] certified![/font_size]")
	
	Transition.fade_out()

func _on_return_to_start_pressed() -> void:
	Game.teardown()
