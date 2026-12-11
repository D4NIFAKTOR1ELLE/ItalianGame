extends CanvasLayer

@onready var score_tally: RichTextLabel = $Scroll/HBox/ScoreTally
@onready var price: RichTextLabel = $Scroll/HBox/Price

var final_score: int
var dishes: Array[DishRes]

func _ready() -> void:
	set_process_input(false)
	
	dishes = Game.dishes_completed
	
	await get_tree().create_timer(1).timeout
	
	reveal()

func reveal() -> void:
	score_tally.clear()
	price.clear()
	
	for dish: DishRes in dishes:
		score_tally.append_text("%s\n" % dish.dish_name.to_upper())
		price.append_text("%s\n" % (dish.difficulty * 10))
		await get_tree().create_timer(0.3).timeout

func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("controls"):
		await next()

func next():
	get_tree().quit()

func _on_return_to_start_pressed() -> void:
	var new_start: CanvasLayer = Globals.start_screen.instantiate()
	Game.add_child(new_start)
	
	Game.teardown()
	queue_free()
