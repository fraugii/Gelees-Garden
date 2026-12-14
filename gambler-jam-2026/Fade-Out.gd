extends ColorRect
var mod = 0
var end_show = false
func _ready() -> void:
	modulate.a = 0
	visible = true
func _process(delta: float) -> void:
	modulate.a = mod
	if GeneralGlobals.watermelon_collected == true:
		if GeneralGlobals.watermelon.finished == true:
			mod += 0.25 * delta
	if mod >= 1:
		await get_tree().create_timer(2).timeout
		GeneralGlobals.show_end_screen = true
