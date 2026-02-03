class_name JiveTurkey
extends CharacterBody2D

@onready var animations = $animations
@onready var state_machine = $state_machine

var health = 2

func _ready():
	state_machine.init(self)
	
func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)
func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)
func _process(delta: float) -> void:
	state_machine.process_frame(delta)

func take_damage():
	print('jive turkey took damage')
	health -= 1
	if health == 0: 
		queue_free()
