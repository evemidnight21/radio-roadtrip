extends Node2D

var left: bool = false
var down: bool = false
var up: bool = false
var right: bool = false

@onready var main: Node2D = $"."
@onready var area_2d: Area2D = $Detector/Area2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left"):
		left = true
	else:
		left = false
		
	if event.is_action_pressed("ui_down"):
		down = true
	else:
		down = false
		
	if event.is_action_pressed("ui_up"):
		up = true
	else:
		up = false
		
	if event.is_action_pressed("ui_right"):
		right = true
	else:
		right = false
		
func _process(_delta: float) -> void:
	for x in area_2d.get_overlapping_areas():
		if left == true and x.name == "Left":
			print("LEFT")
		if down == true and x.name == "Down":
			print("DOWN")
		if up == true and x.name == "Up":
			print("UP")
		if right == true and x.name == "Right":
			print("RIGHT")
