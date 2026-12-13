extends Node

#Screens
var start_screen: PackedScene = preload("res://ui/StartScreen.tscn")
var end_screen: PackedScene = preload("res://ui/EndScreen.tscn")
var game_over: PackedScene = preload("res://ui/GameOver.tscn")
var dish_selection: PackedScene = preload("res://ui/DishSelection.tscn")
var session: PackedScene = preload("res://game/Session.tscn")
var win_screen: PackedScene = preload("res://ui/WinScreen.tscn")

var hand: PackedScene = preload("res://game/elements/Hand.tscn")
var dish_button: PackedScene = preload("res://ui/components/DishButton.tscn")

var dish_table: Dictionary[String, String] = {
	"half_onion": "res://resources/1_Star/half_onion.tres",
	"boot": "res://resources/1_Star/boot.tres",
	"aspic": "res://resources/1_Star/aspic.tres",
	"burnt_toast": "res://resources/1_Star/burnt_toast.tres",
	"sprinkle_fish": "res://resources/1_Star/sprinkle_fish.tres",
	
	"breadsticks": "res://resources/2_Star/breadsticks.tres",
	"whole_onion": "res://resources/2_Star/whole_onion.tres",
	"couscous": "res://resources/2_Star/couscous.tres",
	"tortellini": "res://resources/2_Star/tortellini.tres",

	"cacio_e_pepe": "res://resources/3_Star/cacio_e_pepe.tres",
	"calamari": "res://resources/3_Star/calamari.tres",
	"lasagna": "res://resources/3_Star/lasagna.tres",
	"pasta_with_strawberries": "res://resources/3_Star/pasta_with_strawberries.tres",
	"pineapple_pizza": "res://resources/3_Star/pineapple_pizza.tres",

	"tiramisu": "res://resources/4_Star/tiramisu.tres",
	"spaghetti_all_assassina": "res://resources/4_Star/spaghetti_all_assassina.tres",
	"ramen": "res://resources/4_Star/ramen.tres",
	"trilece": "res://resources/4_Star/trilece.tres",
	
	"pineapple_with_pizza": "res://resources/5_Star/pineapple_with_pizza.tres",
	"biryani": "res://resources/5_Star/biryani.tres",
	"chicken_tagine": "res://resources/5_Star/chicken_tagine.tres",
	"cevapi": "res://resources/5_Star/cevapi.tres",
}

var enemy_table: Dictionary[String, String] = {
	"ant": "res://enemies/Ant.tscn",
	"wasp": "res://enemies/Wasp.tscn",
	"fly": "res://enemies/Fly.tscn",
	"tourist": "res://enemies/Tourist.tscn",
	"italian": "res://enemies/Italian.tscn",
	"stinkbug": "res://enemies/Stinkbug.tscn"
}
