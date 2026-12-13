extends CharacterBody2D

class_name Enemy

@export var Health: int = 5
@export var Max_speed: float = 200
@export var Acceleration: float = 400
@export var Friction: float = 8.5

#Inflict X damage on the food
@export var food_damage_inflicted: int = 2
#Every X seconds
@export var damage_frequency: float = 2.0

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var sound: AudioStreamPlayer = get_node_or_null("Sound")

var dying: bool = false

func init() -> void:
	pass

func _physics_process(delta: float) -> void:
	var input: Vector2 = Vector2(Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left"), Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")).normalized()
	 
	var velocity_weight_x: float = 1.0 - exp( -(Acceleration if input.x else Friction) * delta) 
	velocity.x = lerp(velocity.x, input.x * Max_speed, velocity_weight_x)
	
	var velocity_weight_y: float = 1.0 - exp( -(Acceleration if input.y else Friction) * delta) 
	velocity.x = lerp(velocity.y, input.y * Max_speed, velocity_weight_y)

func take_damage(damage: int) -> void:
	if dying:
		return
	
	Health = Health - damage
	create_tween().tween_property(sprite, "self_modulate", Color.WHITE, 0.2).from(Color(1.0, 0.444, 0.375))
	
	if Health <= 0:
		die()

func death_anim() -> void:
	if dying:
		return
	
	dying = true
	
	#Invulnerability to further hits
	set_collision_mask_value(1, false)
	#DIsables movement
	set_physics_process(false)
	
	sprite.play("Dead")
	if sound:
		sound.play()
		await sound.finished
	
	await get_tree().create_timer(1).timeout
	create_tween().tween_property(sprite, "self_modulate", Color.TRANSPARENT, 0.2).from(Color.WHITE)
	queue_free()

func die() -> void:
	death_anim()

func inflict_damage() -> void:
	Game.session.food.take_damage(food_damage_inflicted)

#What does the enemy do when it reaches the food plate?
func stop() -> void:
	pass

func _on_attack_timer_timeout() -> void:
	inflict_damage()
