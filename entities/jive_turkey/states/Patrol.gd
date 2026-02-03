extends State

@export var hit_state: State 

@export var speed := 20.0

@onready var timer: Timer = $find_new_target_timer

var spawn_pos: Vector2
var patrol_radius: float = 64.0
var target_position: Vector2

func enter(): 
	super()
	spawn_pos = parent.global_position
	pick_new_target()

func close_to_target(): 
	return parent.global_position.distance_to(target_position) < 2

func process_physics(delta: float): 
	 
	if timer.is_stopped() or close_to_target():
		pick_new_target()
	 
	var direction = (target_position - parent.global_position).normalized()
	parent.velocity = direction * speed
	parent.move_and_slide() 
	
	return null

func pick_new_target(): 
	target_position = spawn_pos + Vector2(
		randf_range(-patrol_radius, patrol_radius),
		randf_range(-patrol_radius, patrol_radius)
	) 
	timer.start(10.0)
