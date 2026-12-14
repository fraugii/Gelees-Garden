extends Node
var time = 0

var seeds = 0

var player = CharacterBody2D

var clock_up_collected = false
var time_movable_up = true
var time_blockers_up = []

var clock_down_collected = false
var time_movable_down = true
var time_blockers_down = []

var watermelon_collected = false
var watermelon = null

var current_clock = null

var show_end_screen = false

func _process(delta: float) -> void:
	call_deferred("frame_end")
	

func frame_end():
	if time_blockers_up.is_empty() == true:
		time_movable_up = true
	if time_blockers_down.is_empty() == true:
		time_movable_down = true
