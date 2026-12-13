extends Node

class_name Session

@export var session_time: float = 90.0

@onready var progress_bar: TextureProgressBar = $UI/ProgressBar
@onready var session_end_timer: Timer = $SessionEndTimer
@onready var spawn_timer: Timer = $SpawnTimer
@onready var timer_label: Label = $UI/TimeLabel
@onready var paper_background: TextureRect = $UI/Parallax2D/PaperBackground
@onready var food: Food = $Food
@onready var enemy_root: Node = $Enemies

@onready var session_sign: TextureRect = $UI2/SessionEnd

var dish_resource: DishRes
var base_rect: Rect2
var sides: Array[Vector2] = []
var enemies: Array[PackedScene] = []
var rng: RandomNumberGenerator = RandomNumberGenerator.new()

var food_center: Vector2

func session_start() -> void:
	session_end_timer.wait_time = session_time
	add_spawn_roster()
	create_spawn_field()
	food.sprite.texture = dish_resource.image
	food.init()
	#Max difficulty would be every half sec, min difficulty is 2.5
	
	if dish_resource.difficulty > 3:
		spawn_timer.wait_time = (6 - dish_resource.difficulty) / 1
	elif dish_resource.difficulty == 3:
		spawn_timer.wait_time = (((6 - dish_resource.difficulty) / 1.5) - 0.5)
	else:
		spawn_timer.wait_time = (((6 - dish_resource.difficulty) / 2) - 0.5)
	
	session_end_timer.start()
	spawn_timer.start()

func session_finish() -> void:
	session_end_timer.stop()
	await get_tree().create_timer(0.5).timeout
	session_sign.texture = load("res://assets/img/UI/session_win.png")
	create_tween().set_parallel(true).tween_property(session_sign, "modulate", Color.WHITE, 0.5).from(Color.TRANSPARENT)
	create_tween().set_parallel(true).tween_property(session_sign, "scale", Vector2(1, 1), 0.7).from(Vector2(1.4, 1.4))
	await get_tree().create_timer(2).timeout
	Game.score = Game.score + (dish_resource.difficulty * 100)
	Game.leave_session()

func create_spawn_field() -> void:
	base_rect = Rect2(paper_background.position, paper_background.size)
	
	sides = [
		# Top-left
		Vector2(base_rect.position.x, base_rect.position.y),
		
		# Top-right
		Vector2(base_rect.end.x, base_rect.position.y),

		# Bottom-right
		Vector2(base_rect.end.x, base_rect.end.y),

		# Bottom-left
		Vector2(base_rect.position.x, base_rect.end.y)
	]

func add_spawn_roster() -> void:
	enemies.append(load(Globals.enemy_table.get("ant")))
	enemies.append(load(Globals.enemy_table.get("fly")))
	
	if dish_resource.difficulty > 1:
		enemies.append(load(Globals.enemy_table.get("wasp")))
	
	if dish_resource.difficulty > 2:
		enemies.append(load(Globals.enemy_table.get("stinkbug")))
		enemies.append(load(Globals.enemy_table.get("tourist")))
	
	if dish_resource.difficulty > 4:
		#Immediately deletes tourist
		enemies.pop_back()
		enemies.append(load(Globals.enemy_table.get("italian")))

func spawn_enemy() -> void:
	spawn_timer.stop()
	var new_enemy: Enemy = enemies.pick_random().instantiate()
	new_enemy.global_position = pull_random_point()
	
	enemy_root.add_child(new_enemy)
	new_enemy.init()
	spawn_timer.start()

func pull_random_point() -> Vector2:
	var random_side: int = randi_range(0, 3)
	var random_point: Vector2 = sides[random_side].lerp(sides[(random_side + 1) % 4],randf())
	
	print(random_point)
	return random_point

func game_over() -> void:
	enemy_root.process_mode = Node.PROCESS_MODE_DISABLED
	spawn_timer.stop()
	session_end_timer.stop()

	await get_tree().create_timer(0.5).timeout
	session_sign.texture = load("res://assets/img/UI/session_lost.png")
	create_tween().set_parallel(true).tween_property(session_sign, "modulate", Color.WHITE, 0.5).from(Color.TRANSPARENT)
	create_tween().set_parallel(true).tween_property(session_sign, "scale", Vector2(1, 1), 0.7).from(Vector2(1.4, 1.4))

	await get_tree().create_timer(2).timeout

	Game.game_over()

func final_screen() -> void:
	await get_tree().create_timer(5).timeout
	spawn_timer.stop()
	session_end_timer.stop()
	enemy_root.process_mode= Node.PROCESS_MODE_DISABLED
	Game.final_screen()

func _process(_delta: float) -> void:
	timer_label.set_text(_format_seconds(session_end_timer.time_left))
	progress_bar.value = session_end_timer.time_left

func _format_seconds(time: float) -> String:
	var minutes: float = time / 60
	var seconds: float = fmod(time, 60)

	return "%02d:%02d" % [minutes, seconds]

func _on_timer_timeout() -> void:
	spawn_timer.stop()
	
	for enemy: Enemy in enemy_root.get_children():
		enemy.die()

	session_end_timer.stop()
	Game.dishes_completed.append(dish_resource)
	session_finish()

func _on_food_body_entered(body: Node2D) -> void:
	if body is Enemy:
		body.stop()
