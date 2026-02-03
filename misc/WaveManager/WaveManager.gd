extends Node
 
@export var spawn_points_node: Node
@export var waves_loader: Node

signal wave_started(wave_index)
signal wave_completed(wave_index)
signal wave_enemy_update(enemies_left)

signal all_waves_completed()

var waves: Array = []
var current_wave = 0
var enemies_alive = 0
var spawning = false 

func _ready(): 
	waves = waves_loader.get_waves()
	
func start_wave(index: int):
	if index >= waves.size():
		emit_signal('all_waves_completed')
		return
		
	var wave = waves[index] 
	var delay = wave.get('delay', 1.0)
	
	call_deferred('spawn_wave', delay)
	
func spawn_wave(delay: float):
	# delay wave start
	print('delaying start')
	await get_tree().create_timer(delay).timeout
	emit_signal("wave_started", current_wave)
	print('starting wave')
	var wave = waves[current_wave] 
	
	for wave_enemy in wave.get('enemies', []):
		for count in wave_enemy.get('count', 0):
			var enemy_scene = wave_enemy.get('scene')
			var enemy = enemy_scene.instantiate()
			
			# choose random start point
			var spawn_point = spawn_points_node.get_children().pick_random()
			enemy.global_position = spawn_point.global_position
			
			# track when the enemy dies
			enemy.connect("tree_exited", Callable(self, "_on_enemy_died"))
			
			enemies_alive += 1
			print('about to spawn enemy')
			call_deferred('spawn_enemy', enemy)
	
	emit_signal("wave_enemy_update", enemies_alive)

func spawn_enemy(enemy):
	print('spawning enemy')
	await get_tree().create_timer(randf_range(0, 5)).timeout
	get_tree().current_scene.add_child(enemy)

func _on_enemy_died():
	enemies_alive -= 1
	emit_signal("wave_enemy_update", enemies_alive)
	if(enemies_alive <= 0):
		emit_signal("wave_completed", current_wave)
		print('wave completed')
		current_wave += 1
		start_wave(current_wave)
