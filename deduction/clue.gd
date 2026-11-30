class_name Clue
extends Resource

enum ClueType {
	Basic,
	Name,
	Action,
}

@export var words: String
@export var type: ClueType

func _init(p_words:String = "", p_type:ClueType = ClueType.Basic) -> void:
	words = p_words
	type = p_type
