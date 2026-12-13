extends Enemy

@onready var attack_timer: Timer = $AttackTimer

var base_rect: Rect2
var food_hitbox: Area2D
var target_position: Vector2 = Vector2()
var coming_from_right: bool = true

var left_side: Vector2
var right_side: Vector2

func init() -> void:
	
	left_side = (Game.session.sides[0] + Game.session.sides[3]) / 2
	right_side = (Game.session.sides[1] + Game.session.sides[2]) / 2
	
	left_side.x = left_side.x - 200
	right_side.x = right_side.x + 200
	
	#Comes from left side
	if randi_range(0, 1) == 0:
		coming_from_right = false
		sprite.flip_h = true
		sprite.offset.x = -220
		global_position = left_side
	else:
		global_position = right_side
	
	target_position = Game.session.food_center
	$Collision.shape.size = sprite.sprite_frames.get_frame_texture("Idle", 0).get_size()

func attack() -> void:
	extend()
	await get_tree().create_timer(0.8).timeout
	set_physics_process(false)
	
	sprite.play("PickUp")
	await get_tree().create_timer(0.5).timeout
	inflict_damage()
	
	set_physics_process(true)
	
	sprite.play("Idle")
	retract()

func extend() -> void:
	target_position = Game.session.food_center

func retract() -> void:
	if coming_from_right:
		target_position = right_side
	else:
		target_position = left_side

func take_damage(damage: int) -> void:
	set_physics_process(false)
	Health = Health - damage
	create_tween().tween_property(sprite, "self_modulate", Color.WHITE, 0.2).from(Color(1.0, 0.444, 0.375))
	
	if Health <= 0:
		die()
	
	await get_tree().create_timer(0.2).timeout
	set_physics_process(true)
	retract()

func _physics_process(_delta: float) -> void:
	var direction = global_position.direction_to(target_position)
	
	if global_position.distance_to(target_position) <= 20:
		pick_up()
	else:
		velocity = direction * Max_speed
		move_and_slide()

func pick_up() -> void:
	global_position = (target_position + Vector2(20, 0))
	velocity = Vector2.ZERO
	sprite.play("PickUp")
	
	await get_tree().create_timer(2).timeout
	
	sprite.play("Idle")

func die() -> void:
	attack_timer.stop()
	death_anim()
