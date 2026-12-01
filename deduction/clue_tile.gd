class_name ClueTile
extends Node2D

@export var clue:Clue

var draggable: bool = false
var initial_pos: Vector2
var offset: Vector2

var mouse_on: bool = false
@onready var sprite = $Sprite2D
@onready var label: Label = $Label

func _ready() -> void:
	label.text = clue.word.to_lower()
	
	if clue.type == Clue.ClueType.Name:
		label.text = label.text.capitalize()
		sprite.modulate = Color(0.827, 0.439, 0.0, 1.0)
	elif clue.type == Clue.ClueType.Action:
		sprite.modulate = Color(0.0, 0.439, 0.0, 1.0)
	elif clue.type == Clue.ClueType.Basic:
		sprite.modulate = Color(0.0, 0.439, 0.816, 1.0)


func _process(delta: float) -> void:
	
	if is_mouse_over_sprite(sprite):
		_on_mouse_entered()
		mouse_on = true
	else:
		if mouse_on:
			_on_mouse_exited()
			mouse_on = false
		
	if draggable:
		if Input.is_action_just_pressed("drag_click"):
			initial_pos = global_position
			offset = get_global_mouse_position() - global_position
			ClueDatabase.is_dragging = true
			
		if Input.is_action_pressed("drag_click"):
			global_position = get_global_mouse_position()
		elif Input.is_action_just_released("drag_click"):
			ClueDatabase.is_dragging = false
			
			var tween = get_tree().create_tween()
			if ClueDatabase.selected_slot != null and ClueDatabase.selected_slot.desired_clue.type == clue.type:
				tween.tween_property(self, "position", ClueDatabase.selected_slot.position, 0.2).set_ease(Tween.EASE_OUT)
				ClueDatabase.selected_slot.set_clue(clue)
			else:
				tween.tween_property(self, "global_position", initial_pos, 0.2).set_ease(Tween.EASE_OUT)

func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var size = sprite.texture.get_size() * sprite.scale
	var sprite_rect = Rect2(sprite.global_position - size / 2, size)
	return sprite_rect.has_point(mouse_pos)

func _on_mouse_entered() -> void:
	if not ClueDatabase.is_dragging:
		draggable = true
		scale = Vector2(1.05, 1.05)
	
func _on_mouse_exited() -> void:
	if not ClueDatabase.is_dragging:
		draggable = false
		scale = Vector2(1, 1)
