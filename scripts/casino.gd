extends Node2D

@onready var player = $Player
@onready var shop = $Shop
@onready var shop_popup = $CasinoHud/ShopPopup
@onready var back_button = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/BackButton
@onready var roulette_table = $RouletteTable
@onready var money_label = $CasinoHud/MoneyLabel
@onready var quota_label = $CasinoHud/QuotaLabel


func _ready():
	shop.shop_requested.connect(open_shop)
	back_button.pressed.connect(close_shop)
	
	shop_popup.hide()
	player.can_move = true
	
	roulette_table.game_requested.connect(enter_game)
	
	update_money_display()


func open_shop():
	shop_popup.show()
	player.can_move = false


func close_shop():
	shop_popup.hide()
	player.can_move = true


func enter_game():
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")


func update_money_display():
	money_label.text = "$" + str(GameManager.money)
	quota_label.text = "QUOTA: $" + str(GameManager.money_quota)
