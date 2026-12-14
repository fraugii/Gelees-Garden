extends StaticBody2D
var on = true

@onready var left_hitbox = $Left
@onready var right_hitbox = $Right

var touching_left = false
var touching_right = false
var water_block = preload("res://Objects/Sprinkler/water_block.tscn")
var current_water = Node2D

@onready var sprite = $AnimatedSprite2D
@onready var collision = $CollisionShape2D
@onready var time_prevention_area = $Time_Prevention_Area
@export var valid_times: Array[int] = []
@export var decay_sprite_changes = false
var highest_time = 0
var lowest_time = 0
@export var standard_sprite_name = "On"


func _ready() -> void:
	if valid_times == null:
		valid_times = [0]
	highest_time = 0
	lowest_time = 0 
	lowest_time = valid_times.front()
	highest_time = valid_times.back()



func _process(delta: float) -> void:
	$ZIndicator.offset.y = 12
	if collision.disabled == false:
		$Right.get_child(0).disabled = false
		$Left.get_child(0).disabled = false
	else:
		$Right.get_child(0).disabled = true
		$Left.get_child(0).disabled = true
	if touching_left == true or touching_right == true:
		if valid_times.has(GeneralGlobals.time):
			$ZIndicator.visible = true
		else:
			$ZIndicator.visible = false
	else:
		$ZIndicator.visible = false
	outline()
	#print(get_children())
	if touching_left == true:
		if Input.is_action_just_pressed("Select"):
			if GeneralGlobals.player.state == "Grounded" or GeneralGlobals.player.state == "Climbing":
				current_water = water_block.instantiate()
				current_water.position.x = -16
				current_water.direction = "left"
				add_child(current_water)
	if touching_right == true:
		if Input.is_action_just_pressed("Select"):
			if GeneralGlobals.player.state == "Grounded" or GeneralGlobals.player.state == "Climbing":
				current_water = water_block.instantiate()
				current_water.global_position.x = 16
				current_water.direction = "right"
				add_child(current_water)


func Touching_Player_Left(body: Node2D) -> void:
	touching_left = true

func Not_Touching_Player_Left(body: Node2D) -> void:
	touching_left = false


func Touching_Player_Right(body: Node2D) -> void:
	touching_right = true


func Not_Touching_Player_Right(body: Node2D) -> void:
	touching_right = false


func outline():
	if time_prevention_area.get_overlapping_bodies().has(GeneralGlobals.player):
		if GeneralGlobals.time < lowest_time:
			GeneralGlobals.time_movable_up = false
			if GeneralGlobals.time_blockers_up.has(self) == false:
				GeneralGlobals.time_blockers_up.append(self)
		if GeneralGlobals.time > highest_time:
			GeneralGlobals.time_movable_down = false
			if GeneralGlobals.time_blockers_down.has(self) == false:
				GeneralGlobals.time_blockers_down.append(self)
		
	else:
		if GeneralGlobals.time_blockers_up.has(self) == true:
			GeneralGlobals.time_blockers_up.erase(self)
		if GeneralGlobals.time_blockers_down.has(self) == true:
			GeneralGlobals.time_blockers_down.erase(self)
	if valid_times.has(GeneralGlobals.time):
		sprite.visible = true
		collision.disabled = false
		if decay_sprite_changes != false:
			if GeneralGlobals.time == highest_time - 2:
				sprite.animation = "3-Away"
			elif GeneralGlobals.time == highest_time - 1:
				sprite.animation = "2-Away"
			elif GeneralGlobals.time == highest_time:
				sprite.animation = "1-Away"
			else: 
				sprite.animation = standard_sprite_name
		else: 
			sprite.animation = standard_sprite_name
	elif valid_times.has(GeneralGlobals.time) == false:
		collision.disabled = true
		if GeneralGlobals.time == lowest_time - 1:
			if GeneralGlobals.clock_up_collected == true:
				sprite.visible = true
				sprite.animation = "Outline_Red"
			else:
				sprite.visible = false
			time_prevention_area.get_child(0).disabled = false
		elif GeneralGlobals.time == highest_time + 1:
			if GeneralGlobals.clock_down_collected == true:
				sprite.visible = true
				sprite.animation = "Outline_Blue"
			else:
				sprite.visible = false
			time_prevention_area.get_child(0).disabled = false
			
		else:
			time_prevention_area.get_child(0).disabled = true
			if GeneralGlobals.time_blockers_down.has(self) == true:
				GeneralGlobals.time_blockers_down.erase(self)
			if GeneralGlobals.time_blockers_up.has(self) == true:
				GeneralGlobals.time_blockers_up.erase(self)
			sprite.visible = false
