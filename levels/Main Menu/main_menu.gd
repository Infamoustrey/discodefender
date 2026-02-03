extends Node2D

func _on_play_button_pressed() -> void:
	SceneTransitionManager.change_scene("res://levels/CoolClub/cool_club.tscn")
