extends State

@export var patrol_state: State 

@onready var main = get_tree().get_root()
@onready var projectile = load("res://entities/naggy_nun/throwing_cross.tscn")
@onready var player = get_tree().get_nodes_in_group("player")[0]  


func enter(): 
	super()
	shoot()
	
func process_physics(delta: float):
	return patrol_state

func shoot():
	var direction = (player.global_position - parent.global_position).normalized()
	var instance = projectile.instantiate()
	
	var spawn_position = parent.global_position + direction * 20.0
	
	instance.direction = direction
	instance.rotation = direction.angle()
	instance.spawn_position = spawn_position 
	main.add_child.call_deferred(instance)
