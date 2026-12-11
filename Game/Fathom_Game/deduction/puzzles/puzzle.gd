class_name Puzzle
extends Control

signal evidence_pressed(evidence_btn: EvidenceButton)
signal puzzle_solved()

var index = 0
@export var database :=  1
var evidence_btn_scene := preload("uid://da0meynh3bg24")
@export var answers: Array[Clue] = []
@onready var corkboard: NinePatchRect = $Corkboard
@onready var detective_window: DetectiveWindow = $"../../.."
@onready var panel_container: PanelContainer = $PanelContainer

func _ready() -> void:
	var slot_index: int = 0
	for child in panel_container.get_children():
		if child is ClueSlot:
			child.desired_clue = answers[slot_index]
			child.set_color()
			slot_index += 1

#for puzzle testing, gives evidence automatically with space
#func _process(delta: float) -> void:
	#
	#if database == 1 and Input.is_action_just_pressed("ui_accept"):
		#add_evidence(EvidenceDatabase.puzzle_1_database[index])
		#index += 1
	#if database == 2 and Input.is_action_just_pressed("eat"):
		#add_evidence(EvidenceDatabase.puzzle_2_database[index])
		#index += 1

func check_solved() -> bool:
	for child in panel_container.get_children():
		if child is ClueSlot:
			if not child.contained_clue:
				return false
			else:
				if child.desired_clue.word.to_lower() != child.contained_clue.word.to_lower():
					return false
					
	for child in panel_container.get_children():
		if child is ClueSlot:
			child.solved()
	
	emit_signal("puzzle_solved")
	return true


func add_evidence(new_evidence: Evidence) -> void:
	var new_btn := evidence_btn_scene.instantiate()
	new_btn.evidence = new_evidence
	self.add_child(new_btn)
	
	for child in corkboard.get_children():
		if not child.is_in_group("evidence_btn"):
			new_btn.global_position = child.global_position
			new_btn.connect("pressed", _on_evidence_btn_pressed.bind(new_btn))
			child.queue_free()
			return

func activate_platforms() -> void:
	for child in panel_container.get_children():
		if child is ClueSlot:
			child.is_active = true

func _on_evidence_btn_pressed(btn: EvidenceButton) -> void:
	emit_signal("evidence_pressed", btn)
