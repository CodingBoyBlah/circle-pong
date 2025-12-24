extends CharacterBody2D

var movingLeft = false
var movingRight = false
var coll = move_and_collide(Vector2(1, 0))
var start = true

func move(num):
	rotate(num)

func _physics_process(delta):
	if start == true:
		start = false
		move(-0.1)
		move(0.1)
	if Input.get_action_strength("move_left"):
		move(-3 * delta)
	if Input.get_action_strength("move_right"):
		move(3 * delta)
	if movingLeft == true:
		move(-3 * delta)
	if movingRight == true:
		move(3 * delta)
			


func _on_Left_Button_button_down():
	movingLeft = true

func _on_Left_Button_button_up():
	movingLeft = false

func _on_Right_Button_button_down():
	movingRight = true
											
func _on_Right_Button_button_up():
	movingRight = false
