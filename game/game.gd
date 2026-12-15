extends Node

var dish_selection: CanvasLayer
var game_over_screen: CanvasLayer
var session: Session
var hand: Hand

var score: int = 0
var dishes_completed: Array[DishRes] = []
var countdown_to_finish: int = 5

var dishes: Array[String]

func start_game() -> void:
	Transition.fade_out()
	dishes = Globals.dish_table.values()
	dish_selection = Globals.dish_selection.instantiate()
	add_child(dish_selection)

func enter_session(resource: DishRes) -> void:
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	dish_selection.queue_free()
	session = Globals.session.instantiate()
	session.dish_resource = resource
	add_child(session)
	hand = Globals.hand.instantiate()
	session.add_child(hand)
	Transition.fade_out()
	session.session_start()

func leave_session() -> void:
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	hand.queue_free()
	session.queue_free()
	countdown_to_finish = countdown_to_finish - 1
	if countdown_to_finish <= 0:
		finish_game()
	else:
		dish_selection = Globals.dish_selection.instantiate()
		add_child(dish_selection)
		Transition.fade_out()

func game_over() -> void:
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	game_over_screen = Globals.game_over.instantiate()
	add_child(game_over_screen)
	Transition.fade_out()

func finish_game() -> void:
	var win_screen: CanvasLayer = Globals.win_screen.instantiate()
	
	add_child(win_screen)
	Transition.fade_out()

func finish_game_early() -> void:
	var end_screen: CanvasLayer = Globals.end_screen.instantiate()
	end_screen.final_score = score
	
	add_child(end_screen)

func teardown():
	Transition.fade_in()
	await Transition.animplayer.animation_finished
	var start_screen: CanvasLayer = Globals.start_screen.instantiate()
	get_tree().root.add_child(start_screen)
	Transition.fade_out()
	
	score = 0
	countdown_to_finish = 5
	dishes_completed = []
	
	if dish_selection:
		dish_selection.queue_free()
	if session:
		session.queue_free()
	if game_over_screen:
		game_over_screen.queue_free()

	
