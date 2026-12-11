class_name DetectiveClueDatabase
extends Node
## A database for holding global vars
## related to Clues and ClueTiles

# flipped to true when a ClueTile is being dragged, so multiple cannot be moved at once
var is_dragging: bool = false 

# holds a reference to the ClueSlot the player is currently hovering over
var selected_slot: ClueSlot = null

# each clue type has a corresponding color
# used to color-code ClueTiles and ClueSlots
func get_color(type: Clue.ClueType) -> Color:
	if type == Clue.ClueType.Name:
		return Color.DARK_RED
	elif type == Clue.ClueType.Action:
		return Color.GREEN
	else:
		return Color.SKY_BLUE
