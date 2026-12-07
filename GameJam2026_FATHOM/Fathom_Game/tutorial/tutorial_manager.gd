class_name TutorialManager
extends Node

@export var enabled := true
@export var dialog_manager: DialogManager
@export var intro: DialogueDefinition
@export var retry: DialogueDefinition
@export var caught: DialogueDefinition
@export var evidence: DialogueDefinition
@export var detective: DialogueDefinition
@export var finish: DialogueDefinition

const SPARKLE_SCENE: PackedScene = preload("uid://ba6ubpiblmm01")

@onready var main: Main = get_parent() as Main

var _caught_fish := false
var _tutorial_over: bool = false

func begin() -> void:
	if not enabled:
		return
	main.inventory.new_item_added.connect(func(_item: Item) -> void: _caught_fish = true)
	NightManager.pause(true) # freeze clock at 10 PM
	main.sparkle_spawn_timer.stop() # no random sparkles
	main.evidence_spawn_timer.stop()
	main.rod.can_cast = false
	_run()

func _process(delta: float) -> void:
	if not _tutorial_over and Input.is_action_just_pressed("skip_tutorial"):
		_end_tutorial()

func _run() -> void:
	await _say(intro)
	await _fish_tut(_spawn_fish_sparkle, func() -> bool: return _caught_fish)
	await _say(caught)
	await _wait_for_window(main.inventory)
	await _say(evidence)
	await _fish_tut(_spawn_evidence_sparkle,
		func() -> bool: return main.detective_window.num_evidence_collected >= 1)
	await _say(detective)
	await _wait_for_window(main.detective_window)
	await _say(finish)
	_end_tutorial()

func _say(definition: DialogueDefinition) -> void:
	if definition == null or not dialog_manager.start_dialogue(definition):
		return
	main.rod.can_cast = false
	await dialog_manager.dialogue_completed
	main.rod.can_cast = true

func _fish_tut(spawn: Callable, succeeded: Callable) -> void:
	while true:
		spawn.call()
		await FishingManager.state_changed            # sparkle clicked -> minigame starts
		while not FishingManager.is_idle():
			await FishingManager.state_changed        # ...until it ends
		if succeeded.call():
			return
		await _say(retry)

func _wait_for_window(window: Control) -> void:
	while not window.visible:
		await get_tree().process_frame
	while window.visible:
		await get_tree().process_frame

func _spawn_fish_sparkle() -> void:
	var sparkle := SPARKLE_SCENE.instantiate() as Sparkle
	sparkle.item = ItemDatabase.normal_common_item_database[0].duplicate() as Item  # Salmon
	main.add_child(sparkle)
	sparkle.global_position = Vector2(
		randf_range(main.casting_bound_left + 100.0, main.casting_bound_right - 100.0),
		randf_range(main.casting_bound_top + 40.0, main.casting_bound_bottom - 40.0))
	sparkle.lifetime.stop()   # tutorial sparkles don't expire


func _spawn_evidence_sparkle() -> void:
	main.generate_evidence()
	var sparkle := main.get_child(-1) as Sparkle
	if sparkle:
		sparkle.lifetime.stop()


func _end_tutorial() -> void:
	_tutorial_over = true
	NightManager.pause(false) #resume clock
	main._reset_world() # reset casts, enabled rod, restart spawn timers
	dialog_manager._on_dialogue_finished(dialog_manager.active_dialogue, dialog_manager.active_dialogue_id)
	
	var sparkle := main.get_child(-1) as Sparkle
	if sparkle:
		sparkle.queue_free()
	queue_free()
