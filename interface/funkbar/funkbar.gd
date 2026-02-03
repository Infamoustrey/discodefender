extends Node2D

var health: int = 3

@onready var Heart1 = $Bar/Heart1
@onready var Heart2 = $Bar/Heart2
@onready var Heart3 = $Bar/Heart3

func health_changed(new_health: int):
	health = new_health
	
	if health == 3: 
		Heart1.visible = true
		Heart2.visible = true
		Heart3.visible = true
	elif health == 2:
		Heart1.visible = true
		Heart2.visible = true
		Heart3.visible = false
	elif health == 1:
		Heart1.visible = true
		Heart2.visible = false
		Heart3.visible = false
	elif health == 0:
		Heart1.visible = false
		Heart2.visible = false
		Heart3.visible = false
