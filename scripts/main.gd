extends Control

@onready var revolver = $Revolver



func _input(event):
	if event.is_action_pressed("up"):
		revolver.crank_up()
	if event.is_action_pressed("down"):
		revolver.crank_down()
	if event.is_action_pressed("confirm"):
		revolver.fire()
