class_name EvidenceButton
extends Button

@export var evidence: Evidence
var given_clues: bool = false

func _ready() -> void:
	icon = evidence.icon
