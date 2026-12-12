extends Node

#Screens
var start_screen: PackedScene = preload("res://ui/StartScreen.tscn")
var end_screen: PackedScene = preload("res://ui/EndScreen.tscn")
var game_over: PackedScene = preload("res://ui/GameOver.tscn")
var dish_selection: PackedScene = preload("res://ui/DishSelection.tscn")
var session: PackedScene = preload("res://game/Session.tscn")

var hand: PackedScene = preload("res://game/elements/Hand.tscn")
var dish_button: PackedScene = preload("res://ui/components/DishButton.tscn")

var dish_table: Dictionary[String, String] = {
	"half_onion": "res://resources/half_onion.tres",
	"breadsticks": "res://resources/breadsticks.tres",
	"whole_onion": "res://resources/whole_onion.tres",
	"tiramisu": "res://resources/tiramisu.tres",
	"pineapple_pizza": "res://resources/pineapple_pizza.tres",
	"pineapple_with_pizza": "res://resources/pineapple_with_pizza.tres",
	"pasta_with_strawberries": "res://resources/pasta_with_strawberries.tres",
}

var enemy_table: Dictionary[String, String] = {
	"ant": "res://enemies/Ant.tscn",
	"wasp": "res://enemies/Wasp.tscn",
	"tourist": "",
	"italian": "",
	"slug": ""
}
