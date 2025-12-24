extends CharacterBody2D

var score = 0

var speed = 200
var move = Vector2(1, 0)
var collide_time = 0

func _process(delta):
	$Score.text = str(score)

var play_sound = false

func _physics_process(delta):
	var coll = move_and_collide(move*speed*delta)
	if coll != null:
		if collide_time == 0:
			collide_time = Time.get_ticks_msec()
			score += 1
			$AudioStreamPlayer.play()
		move = move.bounce(coll.get_normal())

		# increment score only if time between 2 collisions is 
		# more than 10 msec
		var temp = Time.get_ticks_msec()
		var diff = temp - collide_time
		if diff > 300:
			score += 1
			$AudioStreamPlayer.play()
			collide_time = temp

func _on_Area2D_body_exited(body):
	self.position.x = 0
	self.position.y = 0
	score = 0
