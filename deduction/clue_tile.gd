class_name ClueTile
extends Button

signal dragged(from: Vector2i, to: Vector2i, grid: DragDropGrid)

var _is_dragging: bool = false
var grid_position: Vector2i

func _ready() -> void:
	update_display()
	
func update_display() -> void:
	icon = get_icon()
	text = get_btn_text()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_released("left_click") and _is_dragging:
		icon = get_icon()
		text = get_btn_text()
		_is_dragging = false
		
	if Input.is_action_just_pressed("right_click") and is_hovered():
		projectile_specs = null
		icon = get_icon()
		text = get_btn_text()
		erased.emit(grid_position, get_parent())

	
func get_icon() -> Texture2D:
	if projectile_specs:
		return effects.get_type_icon(projectile_specs.type)
	else:
		return _default_tile
		
func get_btn_text() -> String:
	if projectile_specs:
		return "%1.1f" % [projectile_specs.damage]
	else:
		return ""

func _get_drag_data(_at_position: Vector2) -> Variant:
	if not icon or not projectile_specs:
		return null
		
	var preview: TextureRect = TextureRect.new()
	preview.texture = icon
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.size = Vector2(50, 50)
	set_drag_preview(preview)
	
	icon = _default_tile
	text = ""
	
	_is_dragging = true
	
	return self
	
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	
	if data is not DragDropCell or data == self:
		return false
		
	grab_focus()
	return true
	
func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var temp_icon: Texture2D = self.get_icon()
	self.icon = data.get_icon()
	data.icon = temp_icon
	
	var temp_text: String = self.get_btn_text()
	self.text = data.get_btn_text()
	data.text = temp_text
	
	var temp_specs: ProjectileSpec = self.projectile_specs
	self.projectile_specs = data.projectile_specs
	data.projectile_specs = temp_specs
	
	dragged.emit(data.grid_position, self.grid_position, get_parent())
	
