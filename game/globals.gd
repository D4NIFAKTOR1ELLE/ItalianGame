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
	"half_onion": "res://resources/ImgRef/1_Star/HalfOnion.tres",
	"boot": "res://resources/ImgRef/1_Star/Boot.tres",
	"aspic": "res://resources/ImgRef/1_Star/Aspic.tres",
	"burnt_toast": "res://resources/ImgRef/1_Star/BurntToast.tres",
	"sprinkle_fish": "res://resources/ImgRef/1_Star/SprinkleFish.tres",
	
	"breadsticks": "res://resources/ImgRef/2_Star/breadsticks.tres",
	"whole_onion": "res://resources/ImgRef/2_Star/whole_onion.tres",
	"Couscous": "res://resources/ImgRef/2_Star/Couscous.tres",
	"Spaghetti_all'Assassina": "res://resources/ImgRef/2_Star/spaghetti_all_assassina.tres",
	"tortellini": "res://resources/ImgRef/2_Star/tortellini.tres",

	"cacio_e_pepe": "res://resources/ImgRef/3_Star/cacio_e_pepe.tres",
	"Calamari": "res://resources/ImgRef/3_Star/Calamari.tres",
	"Lasagna": "res://resources/ImgRef/3_Star/Lasagna.tres",
	"pasta_with_Strawberry": "res://resources/ImgRef/3_Star/pasta_with_straberries.tres",
	"pinapple_Pizza": "res://resources/ImgRef/3_Star/pinapple_pizza.tres",

	"tiramisu": "res://resources/ImgRef/4_Star/tiramisu.tres",
	"Spaghetti_all'assassina": "res://resources/ImgRef/4_Star/Spaghetti_all_assassina.tres",
	"Ramen": "res://resources/ImgRef/4_Star/Ramen.tres",
	"Trileçe": "res://resources/ImgRef/4_Star/Trileçe.tres",
	
	"pineapple_with_pizza": "res://resources/ImgRef/5_Star/pineapple_with_pizza.tres",
	"Biryani": "res://resources/ImgRef/5_Star/Biryani.tres",
	"chicken_tagine": "res://resources/ImgRef/5_Star/Chicken_tagine.tres",
	"Civapi": "res://resources/ImgRef/5_Star/Civapi.tres",
}

var enemy_table: Dictionary[String, String] = {
	"ant": "res://enemies/Ant.tscn",
	"wasp": "res://enemies/Wasp.tscn",
	"fly": "res://enemies/Fly.tscn",
	"tourist": "res://enemies/Tourist.tscn",
	"italian": "res://enemies/Italian.tscn",
	"stinkbug": "res://enemies/Stinkbug.tscn"
}
