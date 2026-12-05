class_name HelpPopup
extends Control
## A "?" button in the bottom-right corner. Clicking it shows/hides a panel with
## the game's controls. Everything is built in code, so just attach this script
## to an empty Control node under CanvasLayer.

@export_multiline var help_text: String = "Click to Cast\n\nPress 'E' to Open Inventory\n\nDouble Click to Equip Bait\n\nRight Click to Eat"
@export var margin: int = 12
@export var button_font: Font # drag dogicapixel.ttf here in the Inspector
@export var button_font_size: int = 16
@export var border_width: int = 2 # thickness of the white border, in screen pixels

var _button: Button
var _panel: PanelContainer

func _ready() -> void:
	# Same look as the rest of the UI (CanvasLayer children don't inherit themes)
	theme = preload("uid://cr761wiovmabt")

	# This node only holds the button and panel; it must not block clicks.
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	_button = Button.new()
	_button.text = "?"
	_button.custom_minimum_size = Vector2(40, 40)
	_button.focus_mode = Control.FOCUS_NONE
	if button_font:
		_button.add_theme_font_override("font", button_font)
		_button.add_theme_font_size_override("font_size", button_font_size)
	# Black box with a white border, like the Sunlit / Bait boxes
	_button.add_theme_stylebox_override("normal", _make_box(Color.BLACK))
	_button.add_theme_stylebox_override("hover", _make_box(Color(0.2, 0.2, 0.2)))
	_button.add_theme_stylebox_override("pressed", _make_box(Color(0.4, 0.4, 0.4)))
	for color_name in ["font_color", "font_hover_color", "font_pressed_color"]:
		_button.add_theme_color_override(color_name, Color.WHITE)
	_button.pressed.connect(toggle)
	_button.add_to_group("blocks_cast") # rod.gd won't cast when clicking this
	add_child(_button)
	_anchor_bottom_right(_button, margin)

	_panel = PanelContainer.new()
	_panel.visible = false
	_panel.add_to_group("blocks_cast")
	add_child(_panel)
	# Sit just above the button
	_anchor_bottom_right(_panel, margin + 40 + 8)

	var pad := MarginContainer.new()
	for side in ["margin_left", "margin_right", "margin_top", "margin_bottom"]:
		pad.add_theme_constant_override(side, 12)
	_panel.add_child(pad)

	var box := VBoxContainer.new()
	pad.add_child(box)

	var title := Label.new()
	title.text = "Controls"
	box.add_child(title)

	var body := Label.new()
	body.text = "\n" + help_text
	box.add_child(body)

func _make_box(bg: Color) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = bg
	box.border_color = Color.WHITE
	box.set_border_width_all(border_width)
	return box

func toggle() -> void:
	_panel.visible = not _panel.visible

func _unhandled_input(event: InputEvent) -> void:
	# Esc closes the popup
	if _panel.visible and event.is_action_pressed("ui_cancel"):
		_panel.visible = false
		get_viewport().set_input_as_handled()

# Pins a control to the bottom-right corner; it grows left/up to fit its content.
func _anchor_bottom_right(c: Control, bottom_gap: int) -> void:
	c.anchor_left = 1.0
	c.anchor_right = 1.0
	c.anchor_top = 1.0
	c.anchor_bottom = 1.0
	c.offset_left = -margin
	c.offset_right = -margin
	c.offset_top = -bottom_gap
	c.offset_bottom = -bottom_gap
	c.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	c.grow_vertical = Control.GROW_DIRECTION_BEGIN
