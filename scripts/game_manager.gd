extends Node

var money: int = 0
var match_money: int = 0
var player_lives: int = 3
var enemy_lives: int = 3

var current_round: int = 1
var money_quota: int = 15

var extra_life_owned = false
var extra_confetti_cash_owned = false

var current_enemy: String = "Gambler"



func start_match():
	player_lives = 3
	enemy_lives = 3

func win_match():
	current_round += 1
	money_quota = int(money_quota * 1.5)

func lose_match():
	print("Game over!") # add death screen later

func reset_run():
	money = 0
	match_money = 0
	player_lives = 3
	enemy_lives = 3
	current_round = 1
	money_quota = 15
	extra_life_owned = false
	extra_confetti_cash_owned = false
	current_enemy = "Gambler"

func buy_extra_life():
	if extra_life_owned or money < 25:
		return false
	
	money -= 25
	extra_life_owned = true
	return true

func buy_extra_confetti_cash():
	if extra_confetti_cash_owned or money < 30:
		return false
	
	money -= 30
	extra_confetti_cash_owned = true
	return true
