class_name Puzzle
extends Control


@export var answers: Array[Clue] = []

func _ready() -> void:
	var index: int = 0
	for child in get_children():
		if child is ClueSlot:
			child.desired_clue = answers[index]
			child.set_color()
			index += 1

func check_solved() -> bool:
	for child in get_children():
		if child is ClueSlot:
			if not child.contained_clue:
				return false
			else:
				child.desired_clue.word = child.contained_clue.word
	return true
