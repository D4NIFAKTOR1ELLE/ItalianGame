extends CharacterBody2D

class_name Hand

func _physics_process(_delta: float) -> void:
	global_position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		slap()

func slap() -> void:
	print("Slap")
