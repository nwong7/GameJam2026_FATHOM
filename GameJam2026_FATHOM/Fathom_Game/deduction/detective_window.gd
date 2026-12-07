class_name DetectiveWindow
extends Control

var num_evidence_collected = 0
@onready var description: NinePatchRect = $Description
@onready var desc_background: TextureRect = $Description/Background
@onready var desc_label: RichTextLabel = $Description/RichTextLabel
@onready var title_label: Label = $Description/Label
@onready var clue_grid: TileGrid = $PanelContainer/GridContainer
@onready var slotted_tile_container: Container = $SlottedTileContainer
@onready var puzzle: Puzzle = $DetectiveRect/Control/Puzzle
@onready var world: Main = $"../.."

var ui_initial_pos: Vector2
var ui_slide_offset: Vector2 = Vector2(-1152, 0)
var ui_slide_time: float = 0.5

func _ready() -> void:
	ui_initial_pos = global_position

func _on_puzzle_evidence_pressed(evidence_btn: EvidenceButton) -> void:
	title_label.text = evidence_btn.evidence.name
	desc_label.text = evidence_btn.evidence.desc
	desc_background.texture = evidence_btn.evidence.background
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
	ui_drop_out()


func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()


func _on_arrow_button_pressed() -> void:
	world.inventory.slide_in()
	slide_out() 


func slide_in() -> void:
	global_position = global_position + ui_slide_offset
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position - ui_slide_offset, ui_slide_time).set_ease(Tween.EASE_OUT)
	visible = true
	
func slide_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position + ui_slide_offset, ui_slide_time).set_ease(Tween.EASE_OUT)
	tween.finished.connect(ui_reset)
	
func ui_drop_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position + Vector2(0, 20), 0.1).set_ease(Tween.EASE_OUT)
	tween.finished.connect(ui_reset)
	
func ui_reset() -> void:
	visible = false
	global_position = ui_initial_pos
