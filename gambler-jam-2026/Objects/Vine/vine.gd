extends StaticBody2D
@export var vine_length = 0
@onready var collision = CollisionShape2D
var vine_sprite = preload("res://Objects/Vine/Flowers-Sheet.png")
var current_time = 0

var vine_texture = AtlasTexture
var vine_start_texture = AtlasTexture
var flower_texture = AtlasTexture
var dead_texture = AtlasTexture
var dead_start_texture = AtlasTexture
var current_vine = Sprite2D
var time_planted = 0
var max_height = 6
var growth_mult = 1

func _ready() -> void:
	vine_length = 0
	if get_parent().current_vine != self:
		free()
	if get_parent().planted == false:
		free()
	$Sprite2D.visible = false
	collision = CollisionShape2D.new()
	collision.shape = RectangleShape2D.new()
	collision.shape.size = Vector2(12,16)
	vine_texture = AtlasTexture.new()
	vine_texture.atlas = vine_sprite
	vine_texture.region = Rect2(48,0,16,16)
	flower_texture = AtlasTexture.new()
	flower_texture.atlas = vine_sprite
	flower_texture.region = Rect2(64,0,16,16)
	collision.shape.size.y = 0
	#for i in range(1,vine_length+1):
		#current_vine = Sprite2D.new()
		#current_vine.position.y += (i * -16) + 16
		#if i < vine_length:
			#collision.shape.size.y += 16
			#current_vine.texture = vine_texture
		#elif i == vine_length:
			#collision.shape.size.y += 16
			#current_vine.texture = vine_texture
			#add_child(current_vine)
			#current_vine = Sprite2D.new()
			#current_vine.position.y += (i * -16)
			#collision.shape.size.y += 8
			#current_vine.texture = flower_texture
		#add_child(current_vine)
		#add_child(collision)
	#collision.position.y = -(collision.shape.size.y/2) +8


func _process(delta: float) -> void:
	if get_parent().current_vine != self:
		free()
	if get_parent().planted == false:
		free()
	elif GeneralGlobals.time != current_time:
		current_time = GeneralGlobals.time
		vine_length = current_time - time_planted 
		if vine_length < 0:
			vine_length = 0
		time_changed(GeneralGlobals.time)
	

func time_changed(time):
	for i in get_children():
		i.queue_free()
	collision = CollisionShape2D.new()
	collision.shape = RectangleShape2D.new()
	collision.shape.size = Vector2(12,16)
	vine_texture = AtlasTexture.new()
	vine_texture.atlas = vine_sprite
	vine_texture.region = Rect2(48,0,16,16)
	vine_start_texture = AtlasTexture.new()
	vine_start_texture.atlas = vine_sprite
	vine_start_texture.region = Rect2(32,0,16,16)
	flower_texture = AtlasTexture.new()
	flower_texture.atlas = vine_sprite
	flower_texture.region = Rect2(64,0,16,16)
	dead_start_texture = AtlasTexture.new()
	dead_start_texture.atlas = vine_sprite
	dead_start_texture.region = Rect2(96,0,16,16)
	dead_texture = AtlasTexture.new()
	dead_texture.atlas = vine_sprite
	dead_texture.region = Rect2(80,0,16,16)
	
	collision.shape.size.y = 0
	if current_time - time_planted <= max_height:
		for growth in range(1,growth_mult+1):
			for i in range(1,vine_length+1):
				current_vine = Sprite2D.new()
				current_vine.position.y += (i * -16) + 16
				if i == 1:
					collision.shape.size.y += 16
					current_vine.texture = vine_start_texture
				elif i < vine_length:
					collision.shape.size.y += 16
					current_vine.texture = vine_texture
				elif i == vine_length:
					collision.shape.size.y += 16
					current_vine.texture = vine_texture
					add_child(current_vine)
					current_vine = Sprite2D.new()
					current_vine.position.y += (i * -16)
					collision.shape.size.y += 8
					current_vine.texture = flower_texture
				add_child(current_vine)
			add_child(collision)
			collision.position.y = -(collision.shape.size.y/2) +8
	else:
		current_vine = Sprite2D.new()
		current_vine.texture = dead_start_texture
		add_child(current_vine)
		current_vine = Sprite2D.new()
		current_vine.texture = dead_texture
		current_vine.position.y  = -16
		add_child(current_vine)
		
