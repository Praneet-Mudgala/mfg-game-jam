extends Area2D

signal shop_requested

@onready var sprite = $AnimatedSprite2D

func _ready():
	sprite.play("Idle")
