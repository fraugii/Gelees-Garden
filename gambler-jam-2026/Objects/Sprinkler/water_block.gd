extends StaticBody2D
var direction = "left"
var speed = 128
var water_block = preload("res://Objects/Sprinkler/water_block.tscn")
var current_water = Node2D
var velocity = Vector2(0,0)
func _process(delta: float) -> void:
	velocity = Vector2(0,0)
	if direction == "left":
		velocity.x = -speed * delta
	elif direction == "right":
		velocity.x = speed * delta
	move_and_collide(velocity)
	

func Touched_Wall(body: Node2D) -> void:
	print(body.name)
	if body.name == "Water_Check":
		body.get_parent().max_height = 12
		queue_free()
	else:
		queue_free()
