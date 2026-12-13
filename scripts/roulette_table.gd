extends Area2D

signal game_requested

@onready var sprite = $AnimatedSprite2D


func _ready():
	sprite.play("Idle")


func interact():
	game_requested.emit()
