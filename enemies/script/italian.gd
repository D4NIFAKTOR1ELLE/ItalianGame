extends Enemy

@onready var attack_timer: Timer = $AttackTimer

var target_position: Vector2 = Vector2()
var coming_from_right: bool = true

func init() -> void:
	if randi_range(0, 1) == 0:
		coming_from_right = false
		sprite.flip_h = true
		sprite.offset.x = -220
	
	
	target_position = (Game.session.food_center - global_position).normalized()

func stop() -> void:
	set_physics_process(false)
	attack_timer.start()

func _physics_process(_delta: float) -> void:
	velocity = target_position * Max_speed
	move_and_slide()

func die() -> void:
	attack_timer.stop()
	death_anim()
