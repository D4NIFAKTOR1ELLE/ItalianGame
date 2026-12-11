extends Node

var start_screen: PackedScene = preload("res://ui/StartScreen.tscn")
var end_screen: PackedScene = preload("res://ui/EndScreen.tscn")
var hand: PackedScene = preload("res://game/elements/Hand.tscn")
var dish_button: PackedScene = preload("res://ui/components/DishButton.tscn")

var dish_table: Dictionary = {
	"half_onion": preload("res://resources/half_onion.tres"),
	"breadsticks": preload("res://resources/breadsticks.tres"),
	"whole_onion": preload("res://resources/whole_onion.tres"),
	"tiramisu": preload("res://resources/tiramisu.tres"),
	"pineapple_pizza": preload("res://resources/pineapple_pizza.tres"),
	"pineapple_with_pizza": preload("res://resources/pineapple_with_pizza.tres"),
	"pasta_with_strawberries": preload("res://resources/pasta_with_strawberries.tres"),
}
