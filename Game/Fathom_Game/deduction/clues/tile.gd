class_name ClueTile
extends Control
## Handles the drag-and-drop logic for ClueTiles

# the Clue Resource this tile holds
@export var clue: Clue

# vars for drag and drop
var draggable: bool = false
var offset: Vector2

# is updated with the ClueSlot this is placed in
var current_slot = null

var grid: TileGrid

@onready var slotted_tile_container: Container = $"../../../SlottedTileContainer"
@onready var sprite: TextureRect = $TextureRect
@onready var label: Label = $Label
	

func _ready() -> void:
	
	# configure how the tile looks based on the Clue
	label.text = clue.word
	
	if clue.type == Clue.ClueType.Name:
		label.text = label.text.capitalize()
		
	sprite.modulate = ClueDatabase.get_color(clue.type)
	
	# set the grid
	grid = get_parent()

func _process(_delta: float) -> void:
	
	# if the tile isn't currently being dragged,
	if draggable:
		# when clicked, this updates its offset and the global dragging flag
		if Input.is_action_just_pressed("drag_click"):
			offset = get_global_mouse_position() - global_position
			ClueDatabase.is_dragging = true
		
		# while clicked, update the tile to be at the mouse pointer
		if Input.is_action_pressed("drag_click"):
			global_position = get_global_mouse_position() - offset
		
		# when click released, update the global dragging flag
		# and the state of the tile
		elif Input.is_action_just_released("drag_click"):
			ClueDatabase.is_dragging = false
			
			# if the tile slotted into a valid, empty slot
			# that also matches its Clue type, slot it
			if ClueDatabase.selected_slot != null and ClueDatabase.selected_slot.contained_clue == null and ClueDatabase.selected_slot.desired_clue.type == clue.type:
				var tween = get_tree().create_tween()
				tween.tween_property(self, "global_position", ClueDatabase.selected_slot.global_position, 0.2).set_ease(Tween.EASE_OUT)
				if current_slot:
					current_slot.clear_clue()
					current_slot = null
				
				reparent(slotted_tile_container)
				
				current_slot = ClueDatabase.selected_slot
				current_slot.set_clue(clue)
				_play($Audio/Slot)
				
			# if the tile is dragged to a space outside a valid slot,
			else:
				# delete it from the slot it was in
				if current_slot:
					current_slot.clear_clue()
					current_slot = null
				
				# add another tile with the same clue back to the grid
				# and delete this instance
				grid.add_tile(clue)
				queue_free()

func _on_mouse_entered() -> void:
	if not ClueDatabase.is_dragging:
		draggable = true
		scale = Vector2(1.05, 1.05)
	
func _on_mouse_exited() -> void:
	if not ClueDatabase.is_dragging:
		draggable = false
		scale = Vector2(1, 1)

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
