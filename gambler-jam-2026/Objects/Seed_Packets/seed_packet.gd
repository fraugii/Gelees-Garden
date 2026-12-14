extends Area2D

func _process(delta: float) -> void:
	pass
	

func Touched_Player(body: Node2D) -> void:
	GeneralGlobals.seeds += 1
	queue_free()
