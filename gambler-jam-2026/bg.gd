extends ColorRect

func _process(delta: float) -> void:
	visible = true
	color = lerp(Color.DIM_GRAY,Color.BLACK,(1.0/12) * (GeneralGlobals.time + 1))
