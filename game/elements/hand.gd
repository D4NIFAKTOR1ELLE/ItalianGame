extends Area2D

class_name Hand

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var collision: CollisionShape2D = $Collision


var locked: bool = false

func _physics_process(_delta: float) -> void:
	global_position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		slap()

func slap() -> void:
	if locked:
		return
	
	locked = true

	set_collision_mask_value(1, true)
	sprite.play("Slap")
	$Sound.play()
	$Slap.play("Slap")
	
	await get_tree().create_timer(0.3).timeout
	
	set_collision_mask_value(1, false)
	locked = false
	sprite.play("Idle")

func stun() -> void:
	sprite.self_modulate = Color.GRAY
	
	set_physics_process(false)
	
	await get_tree().create_timer(2).timeout
	
	sprite.self_modulate = Color.WHITE
	set_physics_process(true)

func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.take_damage(10)
