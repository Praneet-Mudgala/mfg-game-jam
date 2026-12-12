extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D

@export var speed: float = 200.0

var can_move: bool = true
var facing_direction = "Down"

func _physics_process(_delta: float):
	if not can_move:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	
	var direction = Vector2.ZERO
	
	direction.x = Input.get_axis("left", "right")
	direction.y = Input.get_axis("up", "down")
	
	direction = direction.normalized()
	
	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				facing_direction = "Right"
			else:
				facing_direction = "Left"
		else:
			if direction.y > 0:
				facing_direction = "Down"
			else:
				facing_direction = "Up"
		animated_sprite.play("Walk" + facing_direction)
	else:
		animated_sprite.play("Idle" + facing_direction)
	
	velocity = direction * speed
	
	move_and_slide()
