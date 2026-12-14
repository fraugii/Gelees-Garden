extends Node2D
@export var state = "Neutral"

@onready var sprite = $AnimatedSprite2D

var touching_player = false

@export var time_planted = 0
var current_time = 0

var max_height = 6
var growth_mult = 1
@export var planted = false

var vine = preload("res://Objects/Vine/vine.tscn")
var vine_reloaded = false
var current_vine = null
func _process(delta: float) -> void:
	if touching_player == true:
		if planted == true:
			if GeneralGlobals.time == time_planted:
				$ZIndicator.visible = true
			else:
				$ZIndicator.visible = false
		else:
			if GeneralGlobals.seeds >= 1:
				$ZIndicator.visible = true
			else:
				$ZIndicator.visible = false
	else:
		$ZIndicator.visible = false
	sprite_logic()
	
	$Label.text = str(time_planted)
	
	if state == "Neutral":
		if touching_player == true:
			if Input.is_action_just_pressed("Select"):
				$AudioStreamPlayer.play()
				if GeneralGlobals.seeds > 0:
					time_planted = GeneralGlobals.time
					planted = true
					GeneralGlobals.seeds -= 1
					state = "Seed"
	elif state == "Seed":
		if touching_player == true:
			if Input.is_action_just_pressed("Select"):
				$AudioStreamPlayer.play()
				planted = false
				GeneralGlobals.seeds += 1
				state = "Neutral"
		if time_planted != GeneralGlobals.time:
			state = "Plant"
	elif state == "Plant":
		if GeneralGlobals.time == time_planted:
			state = "Seed"
		if time_planted != GeneralGlobals.time:
			if time_planted != 11:
				if current_vine == null:
					current_vine = vine.instantiate()
					current_vine.max_height = max_height
					current_vine.time_planted = time_planted
					current_vine.position.y = -16
					add_child(current_vine)

func Touched_Player(body: Node2D) -> void:
	touching_player = true
	$ZIndicator.visible = true

func Player_Left(body: Node2D) -> void:
	touching_player = false
	$ZIndicator.visible = false

func sprite_logic():
	if state == "Neutral":
		sprite.animation = "Neutral"
	if state == "Seed":
		sprite.animation = "Seed"
	if state == "Plant":
		if GeneralGlobals.time < time_planted:
			sprite.animation = "Neutral"
		elif GeneralGlobals.time == time_planted:
			sprite.animation = "Seed"
		elif GeneralGlobals.time -  time_planted > max_height:
			sprite.animation = "Dead"
		else:
			sprite.animation = "Plant"
		
