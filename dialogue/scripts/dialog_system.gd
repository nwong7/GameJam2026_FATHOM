extends Control

signal dialogue_finished

@onready var rich_text_label: RichTextLabel = $DialogBox/RichTextLabel
@onready var dialog_border: TextureRect = $DialogBorder/TextureRect2

var dialogue_definition: DialogueDefinition
var dialog_index: int = 0
var finished: bool = false
var active_tween: Tween


func start_dialogue(definition: DialogueDefinition) -> void:
	#print(
	#"UI ", get_instance_id(),
	#" received: ", definition.resource_path
	#)
	
	if definition == null:
		push_warning("DialogSystem: No dialogue definitoin provided.")
		return
	
	if not is_inside_tree():
		return
	
	if not is_instance_valid(rich_text_label):
		push_error("DialogSystem: RichTextLabel is no longer valid.")
		return
	
	dialogue_definition = definition
	dialog_index = 0
	finished = false
	visible = true

	if definition.border_texture != null:
		if is_instance_valid(dialog_border):
			dialog_border.texture = definition.border_texture

	load_dialog()

func load_dialog() -> void:
	if finished or not is_inside_tree():
		return
	
	if not is_instance_valid(rich_text_label):
		push_error("DialogSystem: Cannot load dialogue, RichTextLabel was freed.")
		_complete_dialogue()
		return
	
	
	if active_tween != null and active_tween.is_running():
		active_tween.kill()

	if dialogue_definition == null:
		return

	if dialog_index >= dialogue_definition.lines.size():
		_complete_dialogue()
		return
	
	#print("UI NODE PATH: ", get_path())
	#print("LABEL NODE PATH: ", rich_text_label.get_path())
	#print("LABEL INSTANCE ID: ", rich_text_label.get_instance_id())
	#print("LABEL PARENT: ", rich_text_label.get_parent().get_path())
	var line: DialogueLine = dialogue_definition.lines[dialog_index]
	
	if line == null:
		push_warning("DialohSystem: Dialog contains an empty line.")
		dialog_index += 1
		load_dialog()
		return
	
	#print(
	#"UI ", get_instance_id(),
	#" | resource: ", dialogue_definition.resource_path,
	#" | line index: ", dialog_index,
	#" | text: ", line.text
	#)

	rich_text_label.bbcode_enabled = true
	#print("--- DIALOGUE LABEL DEBUG ---")
	#print("UI instance: ", get_instance_id())
	#print("Resource: ", dialogue_definition.resource_path)
	#print("Line index: ", dialog_index)
	#print("Resource text: ", line.text)
	#print("Formatted text: ", line.get_formatted_text())
	#print("Label text: ", rich_text_label.text)
	#print("Total characters: ", rich_text_label.get_total_character_count())
	#print("Visible characters: ", rich_text_label.visible_characters)
	#print("UI NODE PATH: ", get_path())
	#print("LABEL NODE PATH: ", rich_text_label.get_path())
	#print("LABEL INSTANCE ID: ", rich_text_label.get_instance_id())
	#print("LABEL PARENT: ", rich_text_label.get_parent().get_path())
	#print("----------------------------")
	rich_text_label.text = line.get_formatted_text()
	#print("ASSIGNED TEXT: ", rich_text_label.text)
	#print("ASSIGNED RESOURCE: ", dialogue_definition.resource_path)
	#print("ASSIGNED INDEX: ", dialog_index)

	rich_text_label.visible_characters_behavior = \
		TextServer.VC_CHARS_AFTER_SHAPING
	rich_text_label.visible_characters = 0

	var character_count := rich_text_label.get_total_character_count()
	var speed := maxf(line.characters_per_second, 1.0)
	var duration := float(character_count) / speed

	#print("TEXT BEFORE TWEEN: ", rich_text_label.text)
	active_tween = create_tween()
	active_tween.tween_property(
		rich_text_label,
		"visible_characters",
		character_count,
		duration
	).set_trans(Tween.TRANS_LINEAR)


func _process(_delta: float) -> void:
	if finished or not is_inside_tree():
		return
	
	if not is_instance_valid(rich_text_label):
		_complete_dialogue()
		return

	# If text is still revealing, show the whole current line.
	if active_tween != null and active_tween.is_running():
		if Input.is_key_pressed(KEY_SHIFT):
			active_tween.set_speed_scale(3.0)
		elif Input.is_key_pressed(KEY_CTRL):
			active_tween.set_speed_scale(10.0)
		else:
			active_tween.set_speed_scale(1.0)

	if Input.is_action_just_pressed("ui_accept"):
		if dialogue_definition == null:
			return

		if active_tween != null and active_tween.is_running():
			active_tween.kill()
			rich_text_label.visible_characters = -1
		else:
			dialog_index += 1
			load_dialog()



func _complete_dialogue() -> void:
	if finished:
		return
	
	finished = true
	
	if active_tween != null and active_tween.is_running():
		active_tween.kill()
	SignalBus.dialogue_finished.emit()
	dialogue_finished.emit() #RACE CONDITION CAUGHT!

func _exit_tree() -> void:
	if active_tween != null and active_tween.is_running():
		active_tween.kill()
