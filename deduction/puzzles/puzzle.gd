class_name Puzzle
extends Control

signal evidence_pressed(evidence_btn: EvidenceButton)
signal puzzle_solved()
const POSTER = preload("uid://bdkf0fgaypgo7")

var evidence_btn_scene := preload("uid://da0meynh3bg24")
@export var answers: Array[Clue] = []
@onready var corkboard: NinePatchRect = $Corkboard

func _ready() -> void:
	var index: int = 0
	for child in get_children():
		if child is ClueSlot:
			child.desired_clue = answers[index]
			child.set_color()
			index += 1


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("ui_accept"):
		var c = Clue.new("shawn", Clue.ClueType.Name)
		var a = Evidence.new("Missing Person Poster", "A poster smeared and torn by the uncaring waves.
It depicts a missing person by the name of [color=DARK_RED]Shawn[/color].
He was last seen in August.
Everything else on the page is ruined beyond recognition.", POSTER, [c])
		add_evidence(a)

func check_solved() -> bool:
	for child in get_children():
		if child is ClueSlot:
			if not child.contained_clue:
				return false
			else:
				if child.desired_clue.word.to_lower() != child.contained_clue.word.to_lower():
					return false
					
	for child in get_children():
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

func _on_evidence_btn_pressed(btn: EvidenceButton) -> void:
	emit_signal("evidence_pressed", btn)
