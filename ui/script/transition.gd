extends CanvasLayer

@onready var animplayer: AnimationPlayer = $AnimationPlayer

func fade_in() -> void:
	animplayer.play("fade_in")

func fade_out() -> void:
	animplayer.play("fade_out")

func abrupt_in() -> void:
	$Screen.modulate = Color("#141414")

func abrupt_out() -> void:
	$Screen.modulate = Color.TRANSPARENT
