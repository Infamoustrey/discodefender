extends State

@export var idle_state: State
#@export var shoot_state: State

@onready var timer = $recovery_timer

var recovery_time: float = 0.3
var knockback_strength: float = 200.0
var knockback_direction: Vector2

func enter(): 
	super()
	parent.animations.play("hit")
	timer.start(recovery_time)
	parent.velocity = knockback_direction * knockback_strength
	
func process_physics(delta: float):

	# decay knockback
	parent.velocity = parent.velocity.move_toward(Vector2.ZERO, 800 * delta)
	parent.move_and_slide()
	
	if timer.is_stopped():
		return idle_state
	
	return null

func set_knockback(from_position: Vector2):
	knockback_direction = (parent.global_position - from_position).normalized()
