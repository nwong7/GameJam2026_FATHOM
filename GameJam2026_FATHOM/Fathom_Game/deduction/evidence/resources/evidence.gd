class_name Evidence
extends Resource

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
