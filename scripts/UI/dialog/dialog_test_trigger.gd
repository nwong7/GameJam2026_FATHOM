
extends Node

@export var dialogue_manager: DialogManager
@export var dialogue_to_test: DialogueDefinition


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey \
	and event.pressed \
	and not event.echo \
	and event.keycode == KEY_P:

		if dialogue_manager == null:
			push_warning("Assign a DialogManager first.")
			return

		if dialogue_to_test == null:
			push_warning("Assign a DialogueDefinition first.")
			return

		var started := dialogue_manager.start_dialogue(
			dialogue_to_test
		)

		if started:
			print("Started dialogue: ", dialogue_to_test.dialogue_id)
