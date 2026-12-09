extends CharacterBody2D

@export var speed: float = 200.0

var can_move: bool = true
var facing_direction: Vector2 = Vector2.DOWN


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
		facing_direction = direction
	
	velocity = direction * speed
	
	move_and_slide()
