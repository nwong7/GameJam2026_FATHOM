class_name Clue
extends Resource

enum ClueType {
	Basic,
	Name,
	Action,
}

@export var word: String
@export var type: ClueType

func _init(p_word:String = "", p_type:ClueType = ClueType.Basic) -> void:
	word = p_word
	type = p_type
