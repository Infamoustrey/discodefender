extends CharacterBody2D 

@export var speed = 150.0

@onready var sprite = $sprite
var rotation_speed = 20.0 # radians per second

var direction: Vector2 
var spawn_position: Vector2  

func _ready() -> void:
	global_position = spawn_position 

func _process(delta: float) -> void:
	sprite.rotation += rotation_speed * delta

func _physics_process(delta: float) -> void:
	velocity = direction * speed
	var collision = move_and_collide(direction * speed * delta)
	
	if collision and collision.get_collider().is_in_group("player"):
		collision.get_collider().take_damage(self)
		queue_free()
		
	if collision and collision.get_collider().is_in_group("world"):
		queue_free()
