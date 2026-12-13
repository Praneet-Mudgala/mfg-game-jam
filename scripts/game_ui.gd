extends CanvasLayer

signal crank_up_pressed
signal crank_down_pressed
signal shoot_pressed

@onready var player_lives = $MainUI/PlayerLives
@onready var enemy_lives = $MainUI/EnemyLives

@onready var player_money_label = $MainUI/PlayerMoney/MoneyLabel
@onready var enemy_money_label = $MainUI/EnemyMoney/MoneyLabel

@onready var dial_display = $MainUI/DialDisplay
@onready var status_label = $MainUI/StatusLabel
@onready var quota_label = $MainUI/QuotaLabel

@onready var crank_up_button = $MainUI/Buttons/CrankUpButton
@onready var crank_down_button = $MainUI/Buttons/CrankDownButton
@onready var shoot_button = $MainUI/Buttons/ShootButton

@onready var chamber_slots = [
	$MainUI/GunDisplay/Chamber1,
	$MainUI/GunDisplay/Chamber2,
	$MainUI/GunDisplay/Chamber3,
	$MainUI/GunDisplay/Chamber4,
	$MainUI/GunDisplay/Chamber5,
	$MainUI/GunDisplay/Chamber6,
	$MainUI/GunDisplay/Chamber7,
	$MainUI/GunDisplay/Chamber8
]

@export var empty_texture: Texture2D
@export var bullet_texture: Texture2D
@export var confetti_texture: Texture2D

var life_texture: Texture2D

var dial_textures = {
	1: preload("res://assets/dial/Dial_1.png"),
	2: preload("res://assets/dial/Dial_2.png"),
	3: preload("res://assets/dial/Dial_3.png"),
	4: preload("res://assets/dial/Dial_4.png"),
	5: preload("res://assets/dial/Dial_5.png"),
	6: preload("res://assets/dial/Dial_6.png"),
	7: preload("res://assets/dial/Dial_7.png"),
	8: preload("res://assets/dial/Dial_8.png"),
	9: preload("res://assets/dial/Dial_9.png"),
	10: preload("res://assets/dial/Dial_10.png"),
	11: preload("res://assets/dial/Dial_11.png")
}


func _ready():
	life_texture = load("res://assets/Alive_Life.png")

	crank_up_button.pressed.connect(func(): crank_up_pressed.emit())
	crank_down_button.pressed.connect(func(): crank_down_pressed.emit())
	shoot_button.pressed.connect(func(): shoot_pressed.emit())


func update_lives(player_count: int, enemy_count: int):
	update_life_display(player_lives, player_count)
	update_life_display(enemy_lives, enemy_count)


func update_life_display(container: HBoxContainer, count: int):
	for child in container.get_children():
		child.texture = life_texture
		child.visible = container.get_children().find(child) < count


func update_money(player_amount: int, enemy_amount: int):
	player_money_label.text = str(player_amount)
	enemy_money_label.text = str(enemy_amount)


func update_dial(dial_number: int):
	if dial_textures.has(dial_number):
		dial_display.texture = dial_textures[dial_number]


func update_status(message: String):
	status_label.text = message


func set_buttons_enabled(enabled: bool):
	crank_up_button.disabled = not enabled
	crank_down_button.disabled = not enabled
	shoot_button.disabled = not enabled


func update_chambers(chambers: Array):
	for i in range(chamber_slots.size()):
		var slot = chamber_slots[i]
		
		if i >= chambers.size():
			slot.texture = null
			continue
		
		match chambers[i]:
			0:
				slot.texture = empty_texture
			1:
				slot.texture = bullet_texture
			2:
				slot.texture = confetti_texture


func update_quota(amount: int):
	quota_label.text = "Quota: $" + str(amount)
