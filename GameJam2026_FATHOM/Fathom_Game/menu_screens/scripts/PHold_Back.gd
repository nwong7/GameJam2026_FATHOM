extends Area2D

var original_colors = {}
@export var fileName:String = "Settings_Scene"



# SHADING ----------------------------------------------------------------------------------------------------------------------------------------
func _ready():
	for child in get_children():
		if child is Sprite2D:
			original_colors[child] = child.modulate

func _on_mouse_entered():
	for child in get_children():
		if child is Sprite2D:
			var x =  original_colors[child] * 0.6; 
			child.modulate = Color(x.r, x.g, x.b, 1)

func _on_mouse_exited():
	for child in get_children():
		if child is Sprite2D:
			child.modulate = original_colors[child]
# ----------------------------------------------------------------------------------------------------------------------------------------
# SCENE-CHANGING ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			call_deferred("switch_scene")

func switch_scene():
	ScenePHoldManager.pop_scene()
	


func _on_input_event(_viewport: Node, _event: InputEvent, _shape_idx: int) -> void:
	pass # Replace with function body.
