extends CanvasLayer

@onready var score_tally: RichTextLabel = $Scroll/HBox/ScoreTally
@onready var price: RichTextLabel = $Scroll/HBox/Price
@onready var total_score: Label = $TotalScore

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
		$TotalScore.set_text(str(final_score + (dish.difficulty * 10)).lpad(7, "0"))
		await get_tree().create_timer(0.3).timeout
	
	await get_tree().create_timer(1).timeout
	
	$QuitMessage.show()
	$ReturnToStart.show()

func _on_return_to_start_pressed() -> void:
	Game.teardown()
	queue_free()
