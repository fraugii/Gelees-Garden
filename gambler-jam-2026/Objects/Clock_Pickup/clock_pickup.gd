extends Node2D
@export var clock_direction = "Up"
@onready var sprite = $Clock_Pickup

func _ready() -> void:
	sprite.region_enabled = true
	if clock_direction == "Down":
		sprite.region_rect = Rect2(0,0,16,16)
	if clock_direction == "Up":
		sprite.region_rect = Rect2(16,0,16,16)



func Player_Touched(body: Node2D) -> void:
	$AudioStreamPlayer.play()
	if clock_direction == "Up":
		GeneralGlobals.clock_up_collected = true
		GeneralGlobals.current_clock = self
		$Clock_Pickup/AnimationPlayer.play("Collect")
		await get_tree().create_timer(3).timeout
		GeneralGlobals.current_clock = null
		GeneralGlobals.player.state = "Grounded"
	elif clock_direction == "Down":
		GeneralGlobals.clock_down_collected = true
		GeneralGlobals.current_clock = self
		$Clock_Pickup/AnimationPlayer.play("Collect")
		await get_tree().create_timer(3).timeout
		GeneralGlobals.current_clock = null
		GeneralGlobals.player.state = "Grounded"
	queue_free()
