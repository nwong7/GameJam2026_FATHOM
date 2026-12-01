class_name ClueSlot
extends Node2D

var mouse_on: bool = false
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
	print(ClueDatabase.selected_slot)


func _on_mouse_exited() -> void:
	ClueDatabase.selected_slot = null
