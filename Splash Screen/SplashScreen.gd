extends Node2D

var play_sound = true

func _process(delta):
	if play_sound:
		$AudioStreamPlayer.play()
		play_sound = false

func _on_Button_pressed():
	get_tree().change_scene_to_file("res://Game/Game.tscn")
	
