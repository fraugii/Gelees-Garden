extends Node2D
var finished = false

func Touched_Player(body: Node2D) -> void:
	GeneralGlobals.watermelon = self
	GeneralGlobals.watermelon_collected = true
	$AnimationPlayer.play("Collect")
	await $AnimationPlayer.animation_finished
	finished = true
