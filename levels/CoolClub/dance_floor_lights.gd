extends Node

var light_colors := [
	Color(1, 0.2, 0.6), # pink
	Color(1, 0, 0),     # red
	Color(1, 1, 0),     # yellow
	Color(0.2, 0.6, 1), # blue
	Color(0, 1, 0.6)    # emerald
]

var lights := []

func _ready():
	# Gather all Light2D children (Spotlight, Spotlight2, etc.)
	for child in get_children():
		if child is Light2D:
			lights.append(child)
			# Start individual timers with random offset
			var delay = randf_range(0.2, 1.0)
			_change_color_randomly(child, delay)

func _change_color_randomly(light: Light2D, delay: float) -> void:
	await get_tree().create_timer(delay).timeout
	while true:
		light.color = light_colors[randi() % light_colors.size()]
		await get_tree().create_timer(1.0).timeout
