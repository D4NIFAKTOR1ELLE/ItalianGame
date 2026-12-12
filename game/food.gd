extends Area2D

class_name Food

@onready var mask: AnimatedSprite2D = $Mask
@onready var sprite: Sprite2D = $Mask/Sprite

var dish_health: int = 80
var quarter_size: float = 12.5

func init() -> void:
	Game.session.food_center = global_position
	#dish_health = (10 - Game.session.dish_resource.difficulty) * 10
	quarter_size = float(dish_health) / 4
	mask.play("Normal")

func take_damage(damage: int):
	dish_health = dish_health - damage
	
	create_tween().tween_property(sprite, "self_modulate", Color.WHITE, 0.2).from(Color(1.0, 0.444, 0.375))
	
	if dish_health <= quarter_size * 2:
		mask.play("HalfEaten")
	
	if dish_health <= quarter_size * 1:
		mask.play("AlmostEaten")
		
	if dish_health <= 0:
		mask.play("Eaten")
		Game.session.game_over()
