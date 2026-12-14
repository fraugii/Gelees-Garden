extends Button



func _on_button_down() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Start_Room.tscn")
	
