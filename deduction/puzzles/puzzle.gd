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
				print(child.desired_clue.word.to_lower())
				print(child.contained_clue.word.to_lower())
				if child.desired_clue.word.to_lower() != child.contained_clue.word.to_lower():
					return false
					
	print("TA DA!!!")
	return true


func add_evidence() -> void:
	pass
