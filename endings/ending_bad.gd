extends Control

@export var ending_dialogue: DialogueDefinition
@export_file("*.tscn") var next_scene_path: String
@export var character_portrait: Texture2D

@onready var dialog_manager: DialogManager = $DialogManager
@onready var fade: ColorRect = $Fade
@onready var end_label: Label = $EndLabel


func _ready() -> void:
	end_label.modulate.a = 0.0
	fade.modulate.a = 1.0
	dialog_manager.dialogue_completed.connect(_on_dialogue_completed)
	_play_cutscene()


func _play_cutscene() -> void:
	var tween := create_tween()
	tween.tween_property(fade, "modulate:a", 0.0, 2.0)
	await tween.finished
	await get_tree().create_timer(1.0).timeout
	SignalBus.character_portrait_requested.emit(character_portrait)
	dialog_manager.start_dialogue(ending_dialogue)


func _on_dialogue_completed(_id: StringName) -> void:
	var tween := create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 2.0)
	tween.tween_property(end_label, "modulate:a", 1.0, 1.5)
	tween.tween_interval(3.0)
	await tween.finished
	get_tree().change_scene_to_file(next_scene_path)
