extends AnimatedSprite2D
var parent = CharacterBody2D
func _process(delta: float) -> void:
	parent = get_parent()
	if parent.state == "Grounded":
		if parent.velocity.x < 0:
			animation = "Move_Left"
		if parent.velocity.x > 0:
			animation = "Move_Right"
		elif parent.velocity.x == 0:
			if Input.is_action_pressed("Down"):
				animation = "Squish"
			else:
				animation = "Idle"
	if parent.state == "Climbing":
		if animation != "Climb":
			animation = "Climb"
			play()
	if parent.state == "Falling":
		animation = "Falling"
	if parent.state == "Water":
		animation = "Falling"
	if parent.state == "Watermelon" or parent.state == "Clock_Collect":
		animation = "Happy"
