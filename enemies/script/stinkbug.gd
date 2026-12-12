extends Enemy

@onready var attack_timer: Timer = $AttackTimer

var target_position: Vector2 = Vector2()

func init() -> void:
	target_position = (Game.session.food_center - global_position).normalized()
	sprite.rotation = target_position.angle()

func stop() -> void:
	set_physics_process(false)
	attack_timer.start()

func _physics_process(_delta: float) -> void:
	velocity = target_position * Max_speed
	move_and_slide()

func die() -> void:
	attack_timer.stop()
	death_anim()
