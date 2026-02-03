extends Node2D

@onready var fade_rect := $Canvas/FadeRect
var transition_time := 0.5

func change_scene(new_scene_path: String) -> void: 

	await fade_out()
	
	var current_scene = null
	
	# get root scenes
	var root_scenes = get_tree().root.get_children()
	for scene in root_scenes:
		if scene.is_in_group('level'):
			current_scene = scene
	
	# Remove current scene
	if current_scene:
		current_scene.free()
	
	# Load and switch to the new scene
	var new_scene = load(new_scene_path).instantiate()
	get_tree().root.add_child(new_scene)
	get_tree().current_scene = new_scene

	await fade_in()

	# Unpause after transition
	#get_tree().paused = false


func fade_out() -> void:
	fade_rect.show()
	var tween = create_tween()
	tween.tween_property(fade_rect, "modulate:a", 1.0, transition_time)
	await tween.finished


func fade_in() -> void:
	var tween = create_tween()
	tween.tween_property(fade_rect, "modulate:a", 0.0, transition_time)
	await tween.finished
	fade_rect.hide()
