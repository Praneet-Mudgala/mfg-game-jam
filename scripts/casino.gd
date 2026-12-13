extends Node2D

@onready var player = $Player
@onready var shop = $Shop
@onready var shop_popup = $CasinoHud/ShopPopup
@onready var back_button = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/BackButton
@onready var roulette_table = $RouletteTable
@onready var money_label = $CasinoHud/MoneyLabel
@onready var quota_label = $CasinoHud/QuotaLabel
@onready var shop_money_label = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/MoneyLabel
@onready var extra_life_button = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/ExtraLifeButton
@onready var extra_confetti_button = $CasinoHud/ShopPopup/ShopPanel/VBoxContainer/ExtraConfettiCashButton



func _ready():
	shop.shop_requested.connect(open_shop)
	back_button.pressed.connect(close_shop)
	
	shop_popup.hide()
	player.can_move = true
	
	roulette_table.game_requested.connect(enter_game)
	
	extra_life_button.pressed.connect(purchase_extra_life)
	extra_confetti_button.pressed.connect(purchase_extra_confetti)
	
	update_money_display()


func open_shop():
	shop_popup.show()
	player.can_move = false
	update_shop()


func close_shop():
	shop_popup.hide()
	player.can_move = true


func enter_game():
	get_tree().change_scene_to_file("res://scenes/gameplay.tscn")


func update_money_display():
	money_label.text = "MONEY: $" + str(GameManager.money)
	quota_label.text = "QUOTA: $" + str(GameManager.money_quota)


func update_shop():
	shop_money_label.text = "MONEY: $" + str(GameManager.money)
	
	if GameManager.extra_life_owned:
		extra_life_button.text = "EXTRA LIFE - OWNED"
	elif GameManager.money < 25:
		extra_life_button.text = "$25 - EXTRA LIFE (1)"
	else:
		extra_life_button.text = "$25 - EXTRA LIFE (1)"
	
	if GameManager.extra_confetti_cash_owned:
		extra_confetti_button.text = "EXTRA CONFETTI CASH - OWNED"
	else:
		extra_confetti_button.text = "$30 - EXTRA CONFETTI CASH (1)"


func purchase_extra_life():
	if GameManager.buy_extra_life():
		update_shop()
		update_money_display()


func purchase_extra_confetti():
	if GameManager.buy_extra_confetti_cash():
		update_shop()
		update_money_display()
