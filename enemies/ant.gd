extends Enemy

var target_position: Vector2

func init() -> void:
	target_position = Game.session.food_center

func stop() -> void:
	set_physics_process(false)
	attack_timer.start()

func _physics_process(delta: float) -> void:
	pass
