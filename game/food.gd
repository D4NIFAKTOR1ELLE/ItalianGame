extends Area2D

class_name Food

@onready var sprite: Sprite2D = $Sprite

var dish_health: int = 50

func init() -> void:
	Game.session.food_center = global_position
	dish_health = (10 - Game.session.dish_resource.difficulty) * 10

func take_damage(damage: int):
	dish_health = dish_health - damage
	
	create_tween().tween_property(sprite, "self_modulate", Color.WHITE, 0.2).from(Color(1.0, 0.444, 0.375))
	
	if dish_health <= 0:
		Game.session.game_over()
