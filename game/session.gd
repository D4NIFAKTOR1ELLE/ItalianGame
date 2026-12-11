extends Node

class_name Session

@onready var progress_bar: ProgressBar = $UI/ProgressBar
@onready var timer: Timer = $Timer
@onready var timer_label: Label = $UI/TimeLabel
@export var session_time: float = 90.0

var dish_resource: DishRes

func session_start() -> void:
	timer.wait_time = session_time
	timer.start()

func session_finish() -> void:
	timer.stop()
	Game.leave_session()

func game_over() -> void:
	timer.stop()
	Game.game_over()

func _process(_delta: float) -> void:
	timer_label.set_text(_format_seconds(timer.time_left))
	progress_bar.value = timer.time_left

func _format_seconds(time: float) -> String:
	var minutes := time / 60
	var seconds := fmod(time, 60)

	return "%02d:%02d" % [minutes, seconds]

func _on_timer_timeout() -> void:
	Game.dishes_completed.append(dish_resource)
	session_finish()
