class_name DetectiveWindow
extends Control

@onready var description: NinePatchRect = $Description
@onready var desc_label: RichTextLabel = $Description/RichTextLabel
@onready var title_label: Label = $Description/Label


func _on_close_button_pressed() -> void:
	description.visible = false


func _on_puzzle_evidence_pressed(evidence: Evidence) -> void:
	title_label.text = evidence.name
	desc_label.text = evidence.desc
	description.visible = true
