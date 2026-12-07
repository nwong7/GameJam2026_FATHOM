class_name ClueSlot
extends Node2D


var mouse_on: bool = false
var contained_clue: Clue = null
var desired_clue: Clue
var is_solved: bool = false
@onready var sprite = $TextureRect
@onready var label: Label = $Label

func _ready() -> void:
	label.text = ""


func _process(_delta):
	if not is_solved:
		if is_mouse_over_sprite():
			_on_mouse_entered()
			mouse_on = true
		else:
			if mouse_on:
				_on_mouse_exited()
				mouse_on = false


func is_mouse_over_sprite() -> bool:
	return Rect2(Vector2.ZERO, sprite.size).has_point(sprite.get_local_mouse_position())

func _on_mouse_entered() -> void:
	ClueDatabase.selected_slot = self

func _on_mouse_exited() -> void:
	ClueDatabase.selected_slot = null

func set_color() -> void:
	sprite.modulate = ClueDatabase.get_color(desired_clue.type)

func set_clue(new_clue: Clue) -> void:
	contained_clue = new_clue
	get_parent().get_parent().check_solved()
	
func clear_clue() -> void:
	contained_clue = null
	
func solved() -> void:
	label.text = desired_clue.word
	
	if desired_clue.type == Clue.ClueType.Name:
		label.text = label.text.capitalize()
		is_solved = true
