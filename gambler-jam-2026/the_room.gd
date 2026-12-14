extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Debug"):
		get_tree().paused = true
		await get_tree().create_timer(10).timeout
		get_tree().paused = false
