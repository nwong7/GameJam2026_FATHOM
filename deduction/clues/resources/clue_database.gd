class_name DetectiveClueDatabase
extends Node

var is_dragging: bool = false
var selected_slot: ClueSlot = null

var puzzle_1_database: Array[Clue] = [
	Clue.new(
		"Shawn",
		Clue.ClueType.Name
	),
	Clue.new(
		"Morrow",
		Clue.ClueType.Name
	),
	Clue.new(
		"Lethe",
		Clue.ClueType.Basic
	),
	Clue.new(
		"Beach",
		Clue.ClueType.Basic
	),
]

func get_color(type: Clue.ClueType) -> Color:
	if type == Clue.ClueType.Name:
		return Color.DARK_RED
	elif type == Clue.ClueType.Action:
		return Color.GREEN
	else:
		return Color.SKY_BLUE
