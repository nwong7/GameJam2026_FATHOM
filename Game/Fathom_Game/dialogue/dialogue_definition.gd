extends Resource
class_name DialogueDefinition

#represents complete conversation
@export var dialogue_id: StringName
@export var lines: Array[DialogueLine] = []

# Optional visual customization
@export var border_texture: Texture2D
