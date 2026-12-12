extends Button

class_name DishButton

@onready var dish_name: Label = $DishName
@onready var dish_description: Label = $DishDescription
@onready var difficulty_bar: ProgressBar = $Mask/DifficultyBar

func _on_pressed(resource: DishRes) -> void:
	Game.dish_selection.forward_dishes(resource)
	Game.enter_session(resource)
