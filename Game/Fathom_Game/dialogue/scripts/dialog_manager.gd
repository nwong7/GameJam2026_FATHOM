extends CanvasLayer
class_name DialogManager

signal dialogue_completed(dialogue_id: StringName)

@export var dialog_system_scene: PackedScene

var active_dialogue: Control = null
var active_dialogue_id: StringName = &""


func start_dialogue(definition: DialogueDefinition) -> bool:
	if definition == null:
		push_warning("DialogManager: No dialogue definition provided.")
		return false

	if is_instance_valid(active_dialogue):
		push_warning("DialogManager: A dialogue is already active.")
		return false

	active_dialogue = null
	active_dialogue_id = &""
	
	if dialog_system_scene == null:
		push_warning("DialogManager: Dialog system scene is not assigned.")
		return false

	var instance = dialog_system_scene.instantiate()

	if not instance is Control:
		push_error("DialogManager: The dialogue scene root must be a Control.")
		instance.queue_free()
		return false

	if not instance.has_method("start_dialogue") \
	or not instance.has_signal("dialogue_finished"):
		push_error(
			"DialogManager: Dialogue scene is missing required methods or signals."
		)
		instance.free()
		return false

	active_dialogue = instance
	active_dialogue_id = definition.dialogue_id

	instance.dialogue_finished.connect(
		_on_dialogue_finished.bind(instance, definition.dialogue_id),
		CONNECT_ONE_SHOT
	)
	
	add_child(instance)
	#print("Manager instance: ", get_instance_id())
	#print("Starting resource: ", definition.resource_path)
	#print("New UI instance: ", instance.get_instance_id())
	instance.start_dialogue(definition)
	
	return true

func _on_dialogue_finished(source_instance: Control, dialogue_id: StringName) -> void:
	if active_dialogue != source_instance:
		return

	active_dialogue = null
	active_dialogue_id = &""

	if is_instance_valid(source_instance):
		source_instance.queue_free()
		
	dialogue_completed.emit(dialogue_id)
