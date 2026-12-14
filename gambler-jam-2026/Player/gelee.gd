extends CharacterBody2D
var state = "Falling"

var speed = 64

var on_ground = false
@onready var left_corner_push = $Left_Corner_Push
@onready var right_corner_push = $Right_Corner_Push
@onready var ground_check = $Grounded
var vine_touching = null
var water_touching = null


func _ready():
	GeneralGlobals.player = self
	$AudioStreamPlayer.play()

func _process(delta: float) -> void:
	if GeneralGlobals.watermelon_collected == true:
		state = "Watermelon"
	if GeneralGlobals.current_clock != null:
		state = "Clock_Collect"
	velocity = Vector2(0,0)
	if state == "Grounded":
		velocity.y += 4
		if on_ground == false:
			state = "Falling"
		if Input.is_action_pressed("Left"):
			velocity.x += -speed
		if Input.is_action_pressed("Right"):
			velocity.x += speed
		if vine_touching != null:
			if Input.is_action_just_pressed("Up"):
				state = "Climbing"
				on_ground = false
				velocity.y -= 2
	if state == "Climbing":
		if on_ground == true:
			state = "Grounded"
		if on_ground == false && vine_touching == null:
			state = "Falling"
		if Input.is_action_pressed("Up"):
			velocity.y += -speed
		if Input.is_action_pressed("Down"):
			velocity.y += speed
		if Input.is_action_pressed("Left"):
			velocity.x += -speed
		if Input.is_action_pressed("Right"):
			velocity.x += speed
	if state == "Falling":
		if left_corner_push.get_overlapping_bodies() != []:
			velocity.x += 1
		if right_corner_push.get_overlapping_bodies() != []:
			velocity.x -= 1
		velocity.y += 96
		if on_ground == true:
			state = "Grounded"
		if vine_touching != null:
			if Input.is_action_just_pressed("Up"):
				state = "Climbing"
			if Input.is_action_just_pressed("Down"):
				state = "Climbing"
	if state == "Water":
		if water_touching != null:
			if water_touching.direction == "left":
				global_position = Vector2(water_touching.global_position.x-8,water_touching.global_position.y)
			elif water_touching.direction == "right": 
				global_position = Vector2(water_touching.global_position.x+8,water_touching.global_position.y)
	if state == "Watermelon":
		position.x = GeneralGlobals.watermelon.position.x
	if state == "Clock_Collect":
		if GeneralGlobals.current_clock != null:
			position.x = GeneralGlobals.current_clock.position.x
			position.y = GeneralGlobals.current_clock.position.y
	move_and_slide()
	


func Touched_Ground(body: Node2D) -> void:
	on_ground = true
	

func Left_Ground(body: Node2D) -> void:
	if ground_check.get_overlapping_bodies() == []:
		on_ground = false

func Vine_Detected(body: Node2D) -> void:
	vine_touching = body

func Left_Vine(body: Node2D) -> void:
	vine_touching = null


func Water_Touching(body: Node2D) -> void:
	water_touching = body
	state = "Water"

func Left_Water(body: Node2D) -> void:
	if on_ground == true:
		state = "Grounded"
	if on_ground == false:
		state = "Falling"


func music_Finished() -> void:
	$AudioStreamPlayer.play(5.38)
