extends Enemy

var target_position: Vector2 = Vector2()



func init() -> void:
	pass

func stop() -> void:
	set_physics_process(false)
	attack_timer.start()

func _physics_process(_delta: float) -> void:
	velocity = target_position * Max_speed
	move_and_slide()
