extends Waves

func get_waves() -> Array: 
	return [
		{
			"enemies": [
				{ "scene": preload("res://entities/jive_turkey/jive_turkey.tscn"), "count": 3 },  
			],
			"delay": 1.0
		}, 
		{
			"enemies": [
				{ "scene": preload("res://entities/jive_turkey/jive_turkey.tscn"), "count": 3 },  
				{ "scene": preload("res://entities/naggy_nun/naggy_nun.tscn"), "count": 1 }, 
			],
			"delay": 1.0
		}, 
		{
			"enemies": [ 
				{ "scene": preload("res://entities/jive_turkey/jive_turkey.tscn"), "count": 5 },  
				{ "scene": preload("res://entities/naggy_nun/naggy_nun.tscn"), "count": 3 }, 
			],
			"delay": 1.0
		}, 
	]
