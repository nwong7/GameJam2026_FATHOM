@tool
class_name ClueEffect
extends RichTextEffect

var bbcode := "clue"
signal slot_moved(word: String, pos: Vector2)

func _process_custom_fx(char_fx: CharFXTransform) -> bool:
	var text_server := TextServerManager.get_primary_interface()

	slot_moved.emit(char_fx.env.get("word", ""), char_fx.transform.origin)

	char_fx.visible = false
	
	return true
