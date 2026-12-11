class_name Puzzle
extends Control
## Logic for solving puzzles, slotting clue tiles 
## and adding evidence buttons to the detective ui

## Puzzles are made of two components:
##    The clue slots/platforms where the clue tiles are placed
##    The corkboard where evidence buttons are placed

## The corkboard starts with several Pins
## these are empty nodes that will be removed once an evidence button is placed at their position

signal evidence_pressed(evidence_btn: EvidenceButton)
signal puzzle_solved()

@export var database :=  1
@export var answers: Array[Clue] = []

# var index = 0  # used for the Testing Shortcut
var evidence_btn_scene := preload("uid://da0meynh3bg24")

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

	## [Testing Shortcut]
	# gives evidence automatically with space
	#func _process(delta: float) -> void:
		#
		#if database == 1 and Input.is_action_just_pressed("ui_accept"):
			#add_evidence(EvidenceDatabase.puzzle_1_database[index])
			#index += 1
		#if database == 2 and Input.is_action_just_pressed("eat"):
			#add_evidence(EvidenceDatabase.puzzle_2_database[index])
			#index += 1

func check_solved() -> bool:
	# check every tile slots in the puzzle
	# if any of them don't match the desired word, the puzzle isn't solved
	for child in panel_container.get_children():
		if child is ClueSlot:
			if not child.contained_clue:
				return false
			else:
				if child.desired_clue.word.to_lower() != child.contained_clue.word.to_lower():
					return false
	
	# if all clue tile words match the solution,
	# tell all the tile slots they are solved
	for child in panel_container.get_children():
		if child is ClueSlot:
			child.solved()
	
	emit_signal("puzzle_solved")
	return true

## add evidence button to the corkboard
func add_evidence(new_evidence: Evidence) -> void:
	# create a new evidence button
	var new_btn := evidence_btn_scene.instantiate()
	new_btn.evidence = new_evidence
	self.add_child(new_btn)
	
	# set its postion to the first pin node's position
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
