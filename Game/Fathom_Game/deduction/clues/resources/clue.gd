class_name Clue
extends Resource
## Represents the Clues the player can gain
## from analyizing the Evidence they collect

# what type of word this Clue holds
# effects what slots its tile can fit into
# meant to make puzzles a little more managable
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
