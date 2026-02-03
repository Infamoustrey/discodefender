extends CharacterBody2D

@export var speed = 350.0

var direction: Vector2 
var spawn_position: Vector2  

func _ready() -> void:
	global_position = spawn_position 
	
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	var collision = move_and_collide(direction * speed * delta)
	
	if collision and collision.get_collider().is_in_group("enemies"):
		collision.get_collider().take_damage()
		queue_free()

	if collision and collision.get_collider().is_in_group("world"):
		queue_free()
