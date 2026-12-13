extends Node2D

const STARTING_LIVES = 3
const NORMAL_REWARD = 1

const EMPTY = 0
const BULLET = 1
const CONFETTI = 2

var player_lives = STARTING_LIVES
var enemy_lives = STARTING_LIVES

var player_money = 0
var enemy_money = 0

var player_turn = true
var game_over = false
var waiting_for_shot = false

@onready var revolver = $Revolver
@onready var game_ui = $GameUI
@onready var return_button = $GameUI/MainUI/ReturnButton
@onready var player_sprite = $Player/AnimatedSprite2D
@onready var enemy_sprite = $Enemy/AnimatedSprite2D


func _ready():
	randomize()
	
	player_sprite.play("Idle")
	enemy_sprite.play("Idle")
	
	GameManager.match_money = 0
	enemy_money = 0
	
	return_button.hide()
	return_button.pressed.connect(return_to_casino)
	
	game_ui.crank_up_pressed.connect(_on_crank_up)
	game_ui.crank_down_pressed.connect(_on_crank_down)
	game_ui.shoot_pressed.connect(_on_shoot)
	
	game_ui.update_lives(player_lives, enemy_lives)
	game_ui.update_money(GameManager.match_money, enemy_money)
	game_ui.update_dial(revolver.current_dial)
	game_ui.update_status("YOUR TURN")
	
	player_lives = STARTING_LIVES + 1 if GameManager.extra_life_owned else STARTING_LIVES
	
	update_ui()


func update_ui():
	var can_act = player_turn and not game_over and not waiting_for_shot
	
	game_ui.set_buttons_enabled(can_act)
	
	game_ui.update_lives(player_lives, enemy_lives)
	game_ui.update_money(GameManager.match_money, enemy_money)
	game_ui.update_quota(GameManager.money_quota)
	game_ui.update_dial(revolver.current_dial)
	game_ui.update_chambers(revolver.chambers)


func _on_crank_up():
	if not player_turn or game_over or waiting_for_shot:
		return
	
	revolver.crank_up()
	
	game_ui.update_status("DIAL CRANKED UP!")
	
	update_ui()


func _on_crank_down():
	if not player_turn or game_over or waiting_for_shot:
		return
	
	revolver.crank_down()
	
	game_ui.update_status("DIAL CRANKED DOWN!")
	
	update_ui()


func _on_shoot():
	if not player_turn or game_over or waiting_for_shot:
		return
	
	shoot()


func shoot():
	waiting_for_shot = true
	
	update_ui()
	
	AudioManager.play_gunshot()
	
	var result = revolver.fire()
	
	if result == -1:
		game_ui.update_status("THE REVOLVER IS EMPTY!")
		
		waiting_for_shot = false
		
		update_ui()
		
		return
	
	resolve_shot(result, player_turn)
	
	update_ui()
	
	await get_tree().create_timer(1).timeout
	
	waiting_for_shot = false
	
	if not game_over:
		if player_turn:
			end_player_turn()
		else:
			end_enemy_turn()


func resolve_shot(result: int, is_player: bool):
	await play_shoot_animation(is_player)
	
	match result:
		EMPTY:
			if is_player:
				GameManager.match_money += NORMAL_REWARD
				game_ui.update_status("BLANK! YOU EARNED $1!")
			else:
				enemy_money += NORMAL_REWARD
				game_ui.update_status("BLANK! ENEMY EARNED $1!")
		CONFETTI:
			var reward = NORMAL_REWARD * revolver.multiplier
			
			if is_player and GameManager.extra_confetti_cash_owned:
				reward += 3
			
			if is_player:
				GameManager.match_money += reward
				game_ui.update_status("CONFETTI! YOU EARNED $" + str(reward) + "!")
			else: 
				enemy_money += reward
				game_ui.update_status("CONFETTI! ENEMY EARNED $" + str(reward) + "!")
		BULLET:
			if is_player:
				player_lives -= 1
				game_ui.update_status("BANG! YOU LOST A LIFE!")
			else:
				enemy_lives -= 1
				game_ui.update_status("BANG! ENEMY LOST A LIFE!")
			await play_damage_animation(is_player)
	check_game_over()


func end_player_turn():
	player_turn = false
	game_ui.update_status("ENEMY'S TURN")
	update_ui()
	
	enemy_turn()


func end_enemy_turn():
	player_turn = true
	game_ui.update_status("YOUR TURN")
	update_ui()


func enemy_turn():
	if game_over:
		return
	
	await get_tree().create_timer(1).timeout
	
	if game_over:
		return
	
	var cranks = randi_range(0, 3)
	
	for i in range(cranks):
		if randi_range(0, 1) == 0:
			revolver.crank_up()
		else:
			revolver.crank_down()
		
		game_ui.update_status("ENEMY CRANKED THE DIAL!")
		update_ui()
		
		await get_tree().create_timer(0.5).timeout
		
		if game_over:
			return
	
	game_ui.update_status("ENEMY IS SHOOTING!")
	update_ui()
	
	await get_tree().create_timer(0.5).timeout
	
	if game_over:
		return
	
	shoot()


func check_game_over():
	if player_lives <= 0:
		lose_game()
		
	
	elif enemy_money >= GameManager.money_quota:
		lose_game()
		
	
	elif enemy_lives <= 0:
		win_game("YOU SURVIVED!")
		
	
	elif GameManager.money >= GameManager.money_quota:
		win_game("QUOTA REACHED!")
	
	update_ui()


func return_to_casino():
	get_tree().change_scene_to_file("res://scenes/casino.tscn")


func win_game(message: String):
	if game_over:
		return
	
	game_over = true
	
	GameManager.money += GameManager.match_money
	GameManager.match_money = 0
	
	game_ui.update_status(message)
	game_ui.set_buttons_enabled(false)
	return_button.show()
	
	GameManager.win_match()


func lose_game():
	if game_over:
		return
	
	game_over = true
	game_ui.set_buttons_enabled(false)
	
	await get_tree().create_timer(1).timeout
	
	get_tree().change_scene_to_file("res://scenes/death_screen.tscn")


func play_shoot_animation(is_player: bool):
	var sprite = player_sprite if is_player else enemy_sprite
	
	sprite.play("Shoot")
	await sprite.animation_finished
	sprite.play("Idle")


func play_damage_animation(is_player: bool):
	var sprite = player_sprite if is_player else enemy_sprite
	
	sprite.play("Damage")
	await sprite.animation_finished
	sprite.play("Idle")
