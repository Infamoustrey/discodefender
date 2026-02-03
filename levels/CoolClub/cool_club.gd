extends Node2D

@onready var wave_manager = $WaveManager
@onready var audioStreamPlayer = $AudioStreamPlayer
@onready var EnemyCounter: Label = %EnemyCounter
@onready var StartOverButton = %StartOverButton

func _ready() -> void:
	$Nigel.paused = true
	audioStreamPlayer.stop() 
	Dialogic.start('club_start')
	Dialogic.signal_event.connect(_on_dialogic_signal)

func _on_dialogic_signal(v: String):
	if v == 'start_waves':  
		audioStreamPlayer.play()
		$Nigel.paused = false
		wave_manager.start_wave(0)
		%EnemyCounter.visible = true 

func _on_wave_manager_all_waves_completed() -> void:
	EnemyCounter.visible = false
	audioStreamPlayer.stop()
	Dialogic.start('club_end')


func _on_wave_manager_wave_enemy_update(enemies_left: int) -> void:
	var labelText = "Jive Turkeys Left: " + str(enemies_left) 
	EnemyCounter.text = labelText


func _on_nigel_health_changed(new_health: int) -> void:
	if new_health <= 0:
		audioStreamPlayer.stop();
		StartOverButton.visible = true


func _on_start_over_pressed() -> void:
	SceneTransitionManager.change_scene('res://levels/Main Menu/main_menu.tscn')
