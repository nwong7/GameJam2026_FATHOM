class_name EvidenceButton
extends Button

@export var evidence: Evidence

func _ready() -> void:
	icon = evidence.icon
