extends Control

@onready var play_button = $CenterContainer/VBoxContainer/Button


func _ready():
	play_button.pressed.connect(start_game)


func start_game():
	GameManager.reset_run()
	get_tree().change_scene_to_file("res://scenes/casino.tscn")
