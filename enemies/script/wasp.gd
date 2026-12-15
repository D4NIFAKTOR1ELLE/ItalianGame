extends Enemy

@export var movement_length: float = 0.8

var base_rect: Rect2
var food_hitbox: Area2D 
var target_position: Vector2 = Vector2()

func init() -> void:
	base_rect = Game.session.base_rect.grow(-200)
	food_hitbox = Game.session.food

func _physics_process(_delta: float) -> void:
	velocity = target_position * Max_speed
	move_and_slide()

func move():
	if randi_range(1, 10) < 8:
		target_position = ((base_rect.position + Vector2(randf() * base_rect.size.x, randf() * base_rect.size.y)) - global_position).normalized()
	else:
		target_position = (Game.session.food_center - global_position).normalized()
	
	set_physics_process(true)
	
	await get_tree().create_timer(movement_length).timeout
	
	set_physics_process(false)
	if food_hitbox.overlaps_body(self):
		inflict_damage()

func _on_flight_timer_timeout() -> void:
	move()

func take_damage(damage: int) -> void:
	if dying:
		return
	
	Health = Health - damage
	create_tween().tween_property(sprite, "self_modulate", Color.WHITE, 0.2).from(Color(1.0, 0.444, 0.375))
	
	if Health <= 0:
		die()
		return
	
	await get_tree().create_timer(1).timeout
	sting()

func sting() -> void:
	sprite.play("Sting")
	
	if Game.hand.overlaps_body(self):
		Game.hand.stun()
	
	await get_tree().create_timer(0.3).timeout
	
	if !dying:
		sprite.play("Idle")

func die() -> void:
	$FlightTimer.stop()
	death_anim()
