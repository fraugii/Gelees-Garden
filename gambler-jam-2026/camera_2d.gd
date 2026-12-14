extends Camera2D
var previous_zoom = Vector2(2.0,2.0)
func _process(delta: float) -> void:
	if GeneralGlobals.show_end_screen == true:
		position = Vector2(576,0)
		zoom = Vector2(4.0,4.0)
	elif GeneralGlobals.watermelon_collected == true:
		position = Vector2(-120,-104)
		zoom = Vector2(12.0,12.0)
	elif GeneralGlobals.current_clock != null:
		position = GeneralGlobals.current_clock.global_position
		zoom = Vector2(12.0,12.0)
	else:
		if zoom != Vector2(2.0,2.0):
			if previous_zoom == Vector2(2.0,2.0):
				previous_zoom = zoom
			print(zoom)
			print(previous_zoom)
			var new_timer = get_tree().create_timer(1)
			zoom.x = lerp(previous_zoom.x,2.0,new_timer.time_left)
			zoom.y = lerp(previous_zoom.y,2.0,new_timer.time_left)
			position = Vector2(0,0)
		else:
			previous_zoom = Vector2(2.0,2.0)
