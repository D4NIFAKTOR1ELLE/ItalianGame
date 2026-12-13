extends CanvasLayer

@onready var container: VBoxContainer = $Container

var dishes: Array[String]
var menu_count: int = 3
var chosen_candidates: Array

func _ready() -> void:
	dishes = Game.dishes
	$RoundLabel.text = "%s / 5" % Game.countdown_to_finish
	$ScoreLabel.text = str(Game.score)
	pick_random_dishes()

func pick_random_dishes() -> void:
	dishes.shuffle()
	chosen_candidates = []
	
	for i: int in range(menu_count):
		var new_button: Button = Globals.dish_button.instantiate()
		
		container.add_child(new_button)
		chosen_candidates.append(dishes.pop_back())
	
	var container_buttons: Array = container.get_children()
	var counter: int = 0
	
	for dish: String in chosen_candidates:
		var dish_resource: DishRes = load(chosen_candidates[counter])
		var current_button: DishButton = container_buttons[counter]
		
		current_button.dish_name.text = dish_resource.dish_name
		current_button.dish_description.text = dish_resource.description
		current_button.difficulty_bar.value = dish_resource.difficulty
		current_button.pressed.connect(current_button._on_pressed.bind(dish_resource))
		
		counter += 1

func forward_dishes(resource: DishRes):
	chosen_candidates.erase(resource)
	dishes.append_array(chosen_candidates)
	Game.dishes = dishes

func _on_end_game_pressed() -> void:
	Game.finish_game_early()
