class_name ClueSlot
extends Node2D


var mouse_on: bool = false
var contained_clue: Clue = null
var desired_clue: Clue
@onready var sprite = $Sprite2D



func _process(_delta):
	if is_mouse_over_sprite(sprite):
		_on_mouse_entered()
		mouse_on = true
	else:
		if mouse_on:
			_on_mouse_exited()
			mouse_on = false


func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var size = sprite.texture.get_size() * sprite.scale
	var sprite_rect = Rect2(sprite.global_position - size / 2, size)
	return sprite_rect.has_point(mouse_pos)


func _on_mouse_entered() -> void:
	ClueDatabase.selected_slot = self


func _on_mouse_exited() -> void:
	ClueDatabase.selected_slot = null


func set_color() -> void:
	if desired_clue.type == Clue.ClueType.Name:
		sprite.modulate = Color(0.827, 0.439, 0.0, 1.0)
	elif desired_clue.type == Clue.ClueType.Action:
		sprite.modulate = Color(0.0, 0.439, 0.0, 1.0)
	elif desired_clue.type == Clue.ClueType.Basic:
		sprite.modulate = Color(0.0, 0.439, 0.816, 1.0)

func set_clue(new_clue: Clue) -> void:
	contained_clue = new_clue
	get_parent().check_solved()
