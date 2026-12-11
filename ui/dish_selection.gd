extends CanvasLayer

@onready var container: VBoxContainer = $ScrollContainer/Container

var dishes: Array[DishRes] = []
var menu_count: int = 3

func _ready() -> void:
	dishes = pick_random_dishes()

func pick_random_dishes() -> Array:
	var dishes: Array[DishRes] = Globals.dish_table.values()
	
	for i: int in range(3):
		var new_button: Button = Globals.dish_button.instantiate()
		container.add_child(new_button)
	
	#var 
	
	#for dish: DishRes in dishes:
		
	
	return []
