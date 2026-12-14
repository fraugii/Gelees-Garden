extends Sprite2D
var mod = 1

func _ready() -> void:
	$ColorRect.visible = true
	$ColorRect.modulate.a = 1

func _process(delta: float) -> void:
	$ColorRect.modulate.a = mod
	if mod > 0:
		if GeneralGlobals.show_end_screen == true:
			mod -= 0.25 * delta
	else: 
		mod = 0
		$ColorRect.visible = false
		
