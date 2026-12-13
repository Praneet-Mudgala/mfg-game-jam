extends Node

var money: int = 0
var player_lives: int = 3
var enemy_lives: int = 3

var current_round: int = 1
var money_quota: int = 15

var upgrades: Array[String] = []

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
	player_lives = 3
	enemy_lives = 3
	current_round = 1
	money_quota = 15
	upgrades.clear()
	current_enemy = "Gambler"
