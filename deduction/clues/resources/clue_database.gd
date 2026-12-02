class_name DetectiveClueDatabase
extends Node

var is_dragging: bool = false
var selected_slot: ClueSlot = null


func get_color(type: Clue.ClueType) -> Color:
	if type == Clue.ClueType.Name:
		return Color.DARK_RED
	elif type == Clue.ClueType.Action:
		return Color.GREEN
	else:
		return Color.SKY_BLUE
