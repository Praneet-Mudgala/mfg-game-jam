extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D

@export var speed: float = 200.0

var can_move: bool = true
var facing_direction = "Down"

var nearby_interactable = null
@onready var interaction_area = $InteractionArea


func _ready():
	interaction_area.area_entered.connect(_on_area_entered)
	interaction_area.area_exited.connect(_on_area_exited)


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


func _process(_delta):
	if Input.is_action_just_pressed("interact"):
		if nearby_interactable != null:
			nearby_interactable.interact()


func _on_area_entered(area):
	if area.has_method("interact"):
		nearby_interactable = area


func _on_area_exited(area):
	if nearby_interactable == area:
		nearby_interactable = null
