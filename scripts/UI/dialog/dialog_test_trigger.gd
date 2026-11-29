extends Node
class_name DialogTestTrigger

@export var dialog_manager: DialogManager
@export var dialogue_definition: DialogueDefinition


func _ready() -> void:
	if dialog_manager == null:
		push_error("DialogTestTrigger: DialogManager is not assigned.")
	if dialogue_definition == null:
		push_error("DialogTestTrigger: DialogeDefinition is not assigned.")
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("test_dialogue"):
		#print("Attempting to start test dialogue")
		play_test_dialogue()

func play_test_dialogue() -> void:
	#print("TEST 1: play_test_dialogue() entered")
	#print("TEST 2: Manager reference = ", dialog_manager)
	#print("TEST 3: Resource reference = ", dialogue_definition)

	if not is_instance_valid(dialog_manager):
		push_error("DialogTestTrigger: Manager reference is invalid.")
		return

	if dialogue_definition == null:
		push_error("DialogTestTrigger: No dialogue resource is assigned.")
		return

	#print("TEST 4: Calling DialogManager.start_dialogue()")


	var started: bool = dialog_manager.start_dialogue(
			dialogue_definition
		)

	#print("TEST 5: start_dialogue returned ", started)

	#if not started:
		#print("DialogTestTrigger: Dialogue did not start.")
