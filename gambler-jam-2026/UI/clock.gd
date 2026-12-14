extends Sprite2D


func _process(delta: float) -> void:
	if GeneralGlobals.seeds >= 1:
		$Seeds_Indicator.visible = true
		$SeedCounterSheet.visible = true
		$SeedCounterSheet.texture.region = Rect2i((32*GeneralGlobals.seeds)-32,0,32,32)
	else:
		$Seeds_Indicator.visible = false
		$SeedCounterSheet.visible = false
	if GeneralGlobals.player.state == "Grounded":
		if GeneralGlobals.clock_up_collected == true:
			visible = true
			if GeneralGlobals.time_movable_up == true:
				if Input.is_action_just_pressed("Time_Up"):
					if GeneralGlobals.time < 11:
						GeneralGlobals.time += 1
					elif GeneralGlobals.time == 11:
						GeneralGlobals.time = 11
		else:
			visible = false
		if GeneralGlobals.clock_down_collected == true:
			if GeneralGlobals.time_movable_down == true:
				if Input.is_action_just_pressed("Time_Down"):
					if GeneralGlobals.time > 0:
						GeneralGlobals.time -= 1
					elif GeneralGlobals.time == 0:
						GeneralGlobals.time = 0
	if GeneralGlobals.clock_up_collected == true:
		$Forward_UI.visible = true
		if GeneralGlobals.clock_down_collected == true:
			$Back_UI.visible = true
			$Forward_UI.position = Vector2(-16,-48)
			$Back_UI.position = Vector2(16,-48)
		else:
			$Forward_UI.position = Vector2(0,-48)
	$Clock_Hand.rotation_degrees = 30 * GeneralGlobals.time
	
