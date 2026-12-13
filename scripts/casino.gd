extends Node2D

@onready var player = $Player
@onready var shop = $Shop
@onready var shop_popup = $CasinoHud/ShopPopup
@onready var back_button = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/BackButton
@onready var roulette_table = $RouletteTable


func _ready():
	shop.shop_requested.connect(open_shop)
	back_button.pressed.connect(close_shop)
	
	shop_popup.hide()
	player.can_move = true
	
	roulette_table.game_requested.connect(enter_game)


func open_shop():
	shop_popup.show()
	player.can_move = false


func close_shop():
	shop_popup.hide()
	player.can_move = true


func enter_game():
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")
