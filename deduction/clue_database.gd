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
