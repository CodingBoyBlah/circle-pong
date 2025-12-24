extends Node2D

var model = OS.get_model_name()

var score = 0
var play_sound = true

func _process(delta):
	if play_sound:
		$AudioStreamPlayer2.play()
		play_sound = false
	score = $Ball.score
	$Score.text = str(score)
#	if model == "GenericDevice":
#		$LeftButton.hide()
#		$RightButton.hide()
	

func _on_Mute_pressed():
	$Mute.hide()
	$Unmute.show()
	$AudioStreamPlayer2.stop()


func _on_Unmute_pressed():
	$Unmute.hide()
	$Mute.show()
	$AudioStreamPlayer2.play()


func _on_Exit_Button_pressed():
	get_tree().change_scene_to_file("res://Splash Screen/SplashScreen.tscn")
