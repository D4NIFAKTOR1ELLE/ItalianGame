extends Node

var dish_selection: CanvasLayer
var session: Session
var hand: Hand

var score: int = 0
var dishes_completed: Array[DishRes] = []

func start_game():
	dish_selection = Globals.dish_selection.instantiate()
	add_child(dish_selection)

func enter_session(resource: DishRes) -> void:
	dish_selection.queue_free()
	session = Globals.session.instantiate()
	session.dish_resource = resource
	add_child(session)
	hand = Globals.hand.instantiate()
	session.add_child(hand)
	session.session_start()

func leave_session() -> void:
	hand.queue_free()
	session.queue_free()
	dish_selection = Globals.dish_selection.instantiate()
	add_child(dish_selection)

func game_over() -> void:
	var game_over_screen = Globals.game_over_screen.instantiate()
	add_child(game_over_screen)
	teardown()

func finish_game() -> void:
	var end_screen = Globals.end_screen.instantiate()
	end_screen.final_score = score
	
	add_child(end_screen)

func teardown():
	dish_selection = null
	session = null
	score = 0
	dishes_completed = []
	
	var start_screen = Globals.start_screen.instantiate()
	add_child(start_screen)
	
