extends State

@export var move_state: State

@export var dash_speed := 250.0
@export var dash_duration := 0.2

var dash_direction: Vector2

@onready var timer = $dash_timer

func enter(): 
	super() 
	# TODO: add animations
	timer.start(dash_duration)
	parent.velocity = dash_direction * dash_speed
		
func process_physics(delta: float):

	if timer.is_stopped():
		return move_state
	else: 
		parent.move_and_slide()
	
	return null
