#dialog_border.gd
extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.dialogue_finished.connect(_on_dialogue_finished)

func _on_dialogue_finished():
	queue_free()
