extends Area2D

var original_colors = {}
@export var back: bool = true
@export var vfx: bool = false
@export var music: bool = true
@export var control: Node2D



# SHADING ----------------------------------------------------------------------------------------------------------------------------------------
func _ready():
	for child in get_children():
		if child is Label:
			original_colors[child] = child.modulate

func _on_mouse_entered():
	for child in get_children():
		if child is Label:
			var x =  original_colors[child] * 0.6; 
			child.modulate = Color(x.r, x.g, x.b, 1)

func _on_mouse_exited():
	for child in get_children():
		if child is Label:
			child.modulate = original_colors[child]
# ----------------------------------------------------------------------------------------------------------------------------------------
# SCENE-CHANGING ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		call_deferred("switch_scene")

func switch_scene():
	if(music == true):
		if(back == true):
			control.minus_bar()
		else:
			control.plus_bar()
	
