extends ColorRect
var step = 0
var mod = 0

func _ready() -> void:
	$Rect9.modulate.a = 0
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Select"):
		$AudioStreamPlayer.play()
		step += 1
	if step == 1:
		$Rect1.visible = false
	if step == 2:
		$Rect2.visible = false
	if step == 3:
		$Rect3.visible = false
	if step == 4:
		$Rect4.visible = false
	if step == 5:
		$Rect5.visible = false
	if step == 6:
		$Rect6.visible = false
	if step == 7:
		$Rect7.visible = false
	if step == 8:
		$Rect8.visible = false
	if step >= 9:
		$Rect9.modulate.a = mod
		mod += 0.25 * delta
		if mod >= 1:
			await get_tree().create_timer(2).timeout
			get_tree().change_scene_to_file("res://The_Room.tscn")
	
