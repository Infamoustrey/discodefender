extends State

@export var idle_state: State
@export var move_state: State

@onready var main = get_tree().get_root()
@onready var projectile = load("res://entities/nigel_nightwatch/funk_shot.tscn")

@onready var cooldown_timer = $cooldown_timer
var cooldown: float = 0.3

func enter(): 
	super()  

func process_physics(delta: float):
	var shoot_vector = Input.get_vector("shoot_left", "shoot_right", "shoot_up", "shoot_down")
	var move_vector = Input.get_vector("left", "right", "up", "down").normalized()
	
	if move_vector: 
		move_state.move(move_vector)
	
	if shoot_vector != Vector2.ZERO:
		shoot() 
		if !move_vector:
			return idle_state
		else: 
			return move_state 
	else:  
		if !move_vector:
			return idle_state
		else: 
			return move_state 

func shoot(): 
	var shoot_vector = Input.get_vector("shoot_left", "shoot_right", "shoot_up", "shoot_down").normalized()
	
	if(cooldown_timer.is_stopped()): 
		cooldown_timer.start(cooldown)
		
		var direction = shoot_vector
		var instance = projectile.instantiate()
		var spawn_position = parent.global_position + direction * 20.0
		
		instance.direction = direction
		instance.rotation = direction.angle()
		instance.spawn_position = spawn_position 
		main.add_child.call_deferred(instance)
