extends State

@export var move_state: State
@export var shoot_state: State

func enter(): 
	super()
	parent.animations.play("idle")
	parent.velocity = Vector2(0,0)
	
func process_physics(delta: float):
	var move_vector = Input.get_vector("left", "right", "up", "down");
	var shoot_vector = Input.get_vector("shoot_left", "shoot_right", "shoot_up", "shoot_down");
	
	if move_vector: 
		return move_state
	elif shoot_vector: 
		return shoot_state
	return null
