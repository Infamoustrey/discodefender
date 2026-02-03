extends State

@export var idle_state: State
@export var shoot_state: State
@export var slide_state: State

@export var speed := 100.0

func enter(): 
	super() 
	
func process_input(event: InputEvent): 
	
	var shoot_vector = Input.get_vector("shoot_left", "shoot_right", "shoot_up", "shoot_down");
	var move_vector = Input.get_vector("left", "right", "up", "down");
	
	if shoot_vector: 
		return shoot_state
	elif Input.is_action_just_pressed("slide"):
		slide_state.dash_direction =  move_vector
		return slide_state
	return null
		
func process_physics(delta: float):
	var move_vector = Input.get_vector("left", "right", "up", "down").normalized();
	
	if !move_vector:
		return idle_state
	else: 
		move(move_vector)
	
	return null
	
func move(v: Vector2):
	parent.velocity = v * speed
	parent.move_and_slide()
	
