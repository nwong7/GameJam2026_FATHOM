class_name Evidence
extends Resource
## Represents a piece of Evidence the player can collect
## has all the information for displaying that Evidence's
## button on the corkboard and description screen

## Each piece of Evidence also grants the player
## one or more Clues that can be used to solve the puzzle

@export var name: String
@export var desc: String
@export var icon: Texture2D
@export var background: Texture2D
@export var clues: Array

func _init(p_name:String = "", p_desc:String = "", p_icon:Texture2D = null, p_background = null, p_clues = []) -> void:
	name = p_name
	desc = p_desc
	icon = p_icon
	background = p_background
	clues = p_clues
