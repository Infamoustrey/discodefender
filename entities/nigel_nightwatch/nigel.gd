class_name Nigel  
extends CharacterBody2D

@onready var animations = $animations
@onready var state_machine = $state_machine
@onready var hitbox = $hitbox

@onready var death_timer = $death_timer
@onready var DeathSound = $DeathSound

var health = 3
var paused = false;

signal health_changed(new_health: int) 

func _ready():
	hitbox.body_entered.connect(on_hitbox_body_entered)
	state_machine.init(self)
	
func _unhandled_input(event: InputEvent) -> void:
	if !paused:
		state_machine.process_input(event)

func _physics_process(delta: float) -> void: 
	if !paused:
		state_machine.process_physics(delta)

func _process(delta: float) -> void:
	if !paused:
		state_machine.process_frame(delta)

func on_hitbox_body_entered(body): 
	if body.is_in_group("enemies"):
		take_damage(body)

func take_damage(body = null): 
	if body: 
		$state_machine/Hit.set_knockback(body.global_position)
		state_machine.change_state($state_machine/Hit)
		health -= 1
		if health <= 0: 
			paused = true
			animations.play('death')
			DeathSound.play()
			death_timer.start(2)
			emit_signal("died", health) 
		emit_signal("health_changed", health)


func _on_death_timer_timeout() -> void:
	Engine.time_scale = 1
