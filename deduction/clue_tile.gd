class_name ClueTile
extends Node2D

var draggable: bool = false
var is_inside_dropable: bool = false
var body_ref
var initial_pos: Vector2
var offset: Vector2

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		draggable = true
		
	if draggable:
		if Input.is_action_just_pressed("drag_click"):
			initial_pos = global_position
			offset = get_global_mouse_position() - global_position
			ClueDatabase.is_dragging = false
			
		if Input.is_action_pressed("drag_click"):
			global_position = get_global_mouse_position()
		elif Input.is_action_just_released("drag_click"):
			ClueDatabase.is_dragging = false
			
			var tween = get_tree().create_tween()
			if is_inside_dropable:
				tween.tween_property(self, "position", body_ref.position, 0.2).set_ease(Tween.EASE_OUT)
			else:
				tween.tween_property(self, "global_position", initial_pos, 0.2).set_ease(Tween.EASE_OUT)

func _on_mouse_entered() -> void:
	if not ClueDatabase.is_dragging:
		draggable = true
		scale = Vector2(1.05, 1.05)
	
func _on_mouse_exited() -> void:
	if not ClueDatabase.is_dragging:
		draggable = false
		scale = Vector2(1, 1)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("droppable"):
		is_inside_dropable = true
		body.modulate = Color(1.0, 1.0, 1.0, 1.0)
		body_ref = body

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("droppable"):
		is_inside_dropable = false
		body.modulate = Color(1.0, 1.0, 1.0, 0.5)
		body_ref = body
