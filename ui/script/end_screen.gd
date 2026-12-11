extends CanvasLayer

var completion_time
var ornaments_collected

func _ready() -> void:
	set_process_input(false)
	
	
	
	
	await get_tree().create_timer(2).timeout

func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("controls"):
		await next()

func next():
	get_tree().quit()

func _on_return_to_start_pressed() -> void:
	var new_start: CanvasLayer = Globals.start_screen.instantiate()
	Game.add_child(new_start)
	
	queue_free()
