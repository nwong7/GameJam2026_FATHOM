extends Resource
#The line stores the effect settings, but the dialogue system applies them
class_name DialogueLine

@export_multiline var text: String = ""
@export_range(1.0, 120.0, 1.0)
var characters_per_second: float = 30.0

@export var use_shake: bool = false
@export_range(1.0, 60.0, 1.0)
var shake_rate: float = 20.0
@export_range(1.0, 20.0, 1.0)
var shake_level: float = 10.0

#avoid wrapping text that already contains its own shake tags
func get_formatted_text() -> String:
	if use_shake:
		return "[shake rate=%s level=%s]%s[/shake]" % [
			shake_rate,
			shake_level,
			text
		]

	return text
