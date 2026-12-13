extends Control

@onready var return_button = $CenterContainer/VBoxContainer/Button


func _ready():
	return_button.pressed.connect(return_to_menu)
	$player.play("default")
	$enemy.play("default")


func return_to_menu():
	GameManager.reset_run()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
