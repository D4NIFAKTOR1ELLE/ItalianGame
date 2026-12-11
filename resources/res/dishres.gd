extends Resource

class_name DishRes

@export var image: Texture2D = null
@export_range(1, 5, 1) var difficulty: int = 3
@export var dish_name: String = "Default"
@export var description: String = ""
@export var mask_size: Vector2 = Vector2()
