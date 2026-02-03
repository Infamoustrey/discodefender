extends State

@export var hit_state: State 
@export var shoot_state: State 

@export var speed := 20.0

@onready var patrol_timer: Timer = $find_new_target_timer
@onready var reload_timer: Timer = $reload_timer

var spawn_pos: Vector2
var patrol_radius: float = 64.0
var target_position: Vector2

func enter(): 
	super()
	spawn_pos = parent.global_position
	pick_new_patrol_target()
	reload_timer.start(4.0)

func close_to_target(): 
	return parent.global_position.distance_to(target_position) < 2

func process_physics(delta: float): 
	 
	if patrol_timer.is_stopped() or close_to_target():
		pick_new_patrol_target()
		
	if reload_timer.is_stopped(): 
		reload_timer.start(4.0)
		return shoot_state
	 
	var direction = (target_position - parent.global_position).normalized()
	parent.velocity = direction * speed
	parent.move_and_slide() 
	
	return null

func pick_new_patrol_target(): 
	target_position = spawn_pos + Vector2(
		randf_range(-patrol_radius, patrol_radius),
		randf_range(-patrol_radius, patrol_radius)
	) 
	patrol_timer.start(10.0)
