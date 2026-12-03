class_name DetectiveWindow
extends Control

var num_evidence_collected = 0
@onready var description: NinePatchRect = $Description
@onready var desc_label: RichTextLabel = $Description/RichTextLabel
@onready var title_label: Label = $Description/Label
@onready var clue_grid: TileGrid = $PanelContainer/GridContainer
@onready var slotted_tile_container: Container = $SlottedTileContainer
@onready var puzzle: Puzzle = $DetectiveRect/Control/Puzzle
@onready var world: Main = $"../.."


func _on_puzzle_evidence_pressed(evidence_btn: EvidenceButton) -> void:
	title_label.text = evidence_btn.evidence.name
	desc_label.text = evidence_btn.evidence.desc
	description.visible = true
	
	if not evidence_btn.given_clues:
		evidence_btn.given_clues = true
		for clue in evidence_btn.evidence.clues:
			clue_grid.add_tile(clue)
			
func _on_close_button_pressed() -> void:
	description.visible = false


func _on_puzzle_solved() -> void:
	for tile in slotted_tile_container.get_children():
		tile.queue_free()
	
	_play($Audio/Solved)
	
	world.evidence_ending = true


func _on_cancel_button_pressed() -> void:
	visible = false


func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
