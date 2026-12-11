class_name DetectiveWindow
extends Control
## Holds the logic for updating the detective window
## We didn't have time to implement additional puzzles,
## but the functionality to support them exists

var num_puzzles_unlocked: int = 1
var current_puzzle_index: int = 0

var puzzle: Puzzle

# vars for ui tweening
var ui_initial_pos: Vector2
var ui_slide_offset: Vector2 = Vector2(-1152, 0)
var ui_slide_time: float = 0.5

# ui refs
@onready var description: NinePatchRect = $Description
@onready var desc_background: TextureRect = $Description/Background
@onready var desc_label: RichTextLabel = $Description/RichTextLabel
@onready var title_label: Label = $Description/Label
@onready var clue_grid: TileGrid = $PanelContainer/GridContainer
@onready var slotted_tile_container: Container = $SlottedTileContainer
@onready var puzzle_box: Control = $DetectiveRect/PuzzleBox
@onready var right_button: UIButton = $RightButton
@onready var left_button: UIButton = $LeftButton

# main world ref
@onready var world: Main = $"../.."

func _ready() -> void:
	ui_initial_pos = global_position
	puzzle = $DetectiveRect/PuzzleBox/Puzzle1
	puzzle.visible = true
	puzzle.activate_platforms()
	update_puzzle_arrows()

func _on_puzzle_evidence_pressed(evidence_btn: EvidenceButton) -> void:
	# update the evidence description screen and display it
	title_label.text = evidence_btn.evidence.name
	desc_label.text = evidence_btn.evidence.desc
	desc_background.texture = evidence_btn.evidence.background
	description.visible = true
	
	# add this EvidenceButton's clues if they haven't been already
	if not evidence_btn.given_clues:
		evidence_btn.given_clues = true
		for clue in evidence_btn.evidence.clues:
			clue_grid.add_tile(clue)
			
func _on_close_button_pressed() -> void:
	description.visible = false

func _on_puzzle_solved() -> void:
	# delete all the slotted clue tiles
	for tile in slotted_tile_container.get_children():
		tile.queue_free()
	
	_play($Audio/Solved)
	
	# if this was the final puzzle, trigger the evidence ending
	if num_puzzles_unlocked >= puzzle_box.get_child_count():
		world.evidence_ending = true
	else:
		# otherwise, display the next puzzle
		num_puzzles_unlocked += 1
		update_puzzle_arrows()
		
		# change the EvidenceDatabase to reflect the puzzle being currently worked on
		if num_puzzles_unlocked == 2:
			EvidenceDatabase.current_puzzle_database = EvidenceDatabase.puzzle_2_database
			EvidenceDatabase.num_evidence_collected = 0
			puzzle = $DetectiveRect/PuzzleBox/Puzzle2

## ui button pressed functions
func _on_cancel_button_pressed() -> void:
	ui_drop_out()

func _on_arrow_button_pressed() -> void:
	world.inventory.slide_in()
	slide_out() 

func _on_right_button_pressed() -> void:
	current_puzzle_index += 1
	update_puzzles()

func _on_left_button_pressed() -> void:
	current_puzzle_index -= 1
	update_puzzles()


## ui animation functions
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

# update which puzzle is visible
func update_puzzles() -> void:
	for puzzle in puzzle_box.get_children():
		puzzle.visible = false
	
	puzzle_box.get_child(current_puzzle_index).visible = true
	
	update_puzzle_arrows()
	
# hide arrows when there is no previous or next puzzle to switch to
func update_puzzle_arrows() -> void:
	if current_puzzle_index < num_puzzles_unlocked - 1:
		right_button.visible = true
	else:
		right_button.visible = false
		
	if current_puzzle_index > 0:
		left_button.visible = true
	else:
		left_button.visible = false


func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
