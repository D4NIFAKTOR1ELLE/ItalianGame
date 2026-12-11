extends CanvasLayer

class_name Session

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var timer: Timer = $Timer

func session_start() -> void:
	pass

func session_finish() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#_format_seconds()

func _format_seconds(time: float) -> String:
	var minutes := time / 60
	var seconds := fmod(time, 60)
	var milliseconds := fmod(time, 1) * 100

	return "%02d:%02d:%02d" % [minutes, seconds, milliseconds]


func _on_timer_timeout() -> void:
	session_finish()
