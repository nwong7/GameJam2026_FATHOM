extends Control

signal tile_slotted()
signal tile_dropped()

@export var clue:Clue

var draggable: bool = false
var initial_pos: Vector2
var offset: Vector2

var mouse_on: bool = false
var current_slot = null

var grid: TileGrid
@onready var slotted_tile_container: Container = $"../../SlottedTileContainer"
@onready var sprite: TextureRect = $TextureRect
@onready var label: Label = $Label
	

func _ready() -> void:
	label.text = clue.word
	
	if clue.type == Clue.ClueType.Name:
		label.text = label.text.capitalize()
		
	sprite.modulate = ClueDatabase.get_color(clue.type)
	
	await get_tree().process_frame
	initial_pos = global_position
	grid = get_parent()
	

func _process(delta: float) -> void:
	
	if is_mouse_over_sprite(sprite):
		_on_mouse_entered()
		mouse_on = true
	else:
		if mouse_on:
			_on_mouse_exited()
			mouse_on = false
		
	if draggable:
		if Input.is_action_just_pressed("drag_click"):
			offset = get_global_mouse_position() - global_position
			ClueDatabase.is_dragging = true
			
		if Input.is_action_pressed("drag_click"):
			global_position = get_global_mouse_position() - offset
		elif Input.is_action_just_released("drag_click"):
			ClueDatabase.is_dragging = false
			
			var tween = get_tree().create_tween()
			if ClueDatabase.selected_slot != null and ClueDatabase.selected_slot.contained_clue == null and ClueDatabase.selected_slot.desired_clue.type == clue.type:
				tween.tween_property(self, "global_position", ClueDatabase.selected_slot.position, 0.2).set_ease(Tween.EASE_OUT)
				if current_slot:
					current_slot.clear_clue()
					current_slot = null
					
				current_slot = ClueDatabase.selected_slot
				current_slot.set_clue(clue)
				
				reparent(slotted_tile_container)
				
				
				
			else:				
				if current_slot:
					current_slot.clear_clue()
					current_slot = null
				
				grid.add_tile(clue)
				
				queue_free()
				
				
func is_mouse_over_sprite(sprite):
	var mouse_pos = get_global_mouse_position()
	var size = sprite.texture.get_size() * sprite.scale
	var sprite_rect = Rect2(sprite.global_position, size)
	return sprite_rect.has_point(mouse_pos)

func _on_mouse_entered() -> void:
	if not ClueDatabase.is_dragging:
		draggable = true
		scale = Vector2(1.05, 1.05)
	
func _on_mouse_exited() -> void:
	if not ClueDatabase.is_dragging:
		draggable = false
		scale = Vector2(1, 1)
