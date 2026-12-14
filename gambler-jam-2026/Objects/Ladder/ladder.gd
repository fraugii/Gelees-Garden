extends StaticBody2D

@export var height = 1
var current_ladder = Sprite2D
var collision = CollisionShape2D
var ladder_texture = preload("res://Objects/Ladder/Ladder.png")
func _ready() -> void:
	$Ladder.visible = false
	collision = CollisionShape2D.new()
	collision.shape = RectangleShape2D.new()
	collision.shape.size = Vector2(12,16)
	collision.shape.size.y = 0
	for i in range(1,height+1):
		current_ladder = Sprite2D.new()
		current_ladder.position.y += (i * -16) + 16
		collision.shape.size.y += 16
		current_ladder.texture = ladder_texture
		add_child(current_ladder)
	add_child(collision)
	collision.position.y = -(collision.shape.size.y/2) +8
