extends StaticBody2D

@onready var sprite = $Block
@onready var collision = $CollisionShape2D
@onready var time_prevention_area = $Time_Prevention_Area
@export var valid_times: Array[int] = []
@export var decay_sprite_changes = true
@export var standard_sprite_name = "Full"
var highest_time = 0
var lowest_time = 0
func _ready() -> void:
	if valid_times == null:
		valid_times = [0]
	highest_time = 0
	lowest_time = 0 
	lowest_time = valid_times.front()
	highest_time = valid_times.back()
	if highest_time == 11:
		decay_sprite_changes = false
	

func _process(delta: float) -> void:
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
