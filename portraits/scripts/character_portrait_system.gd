
extends CanvasLayer

@onready var character_portrait: TextureRect = $CharacterPortrait

const PORTRAIT_SIZE := Vector2(192.0, 192.0)
const INITIAL_MARGIN := 24.0


func _ready() -> void:
	print("Portrait System: READY")

	character_portrait.set_anchors_preset(Control.PRESET_TOP_LEFT)
	character_portrait.custom_minimum_size = PORTRAIT_SIZE
	character_portrait.size = PORTRAIT_SIZE
	# character_portrait.visible = false

	_center_portrait()

	SignalBus.character_portrait_requested.connect(_show_portrait)
	SignalBus.character_portrait_hidden.connect(_hide_portrait)
	SignalBus.dialogue_finished.connect(_hide_portrait)


func _center_portrait() -> void:
	var viewport_size := get_viewport().get_visible_rect().size

	character_portrait.position = Vector2(
		INITIAL_MARGIN,
		(viewport_size.y - PORTRAIT_SIZE.y) / 2.0
	)


func _show_portrait(portrait: Texture2D) -> void:
	print("Portrait System: RECEIVED PORTRAIT REQUEST")

	if portrait == null:
		print("Portrait System: ERROR - Texture is NULL")
		_hide_portrait()
		return

	character_portrait.texture = portrait
	character_portrait.size = PORTRAIT_SIZE
	character_portrait.visible = true
	#debugging
	var dbg := ColorRect.new()
	dbg.color = Color.MAGENTA
	dbg.position = character_portrait.position
	dbg.size = PORTRAIT_SIZE
	add_child(dbg)
	move_child(dbg, 0)  # behind the portrait
	character_portrait.modulate = Color.WHITE
	character_portrait.z_index = 100

	print("Portrait System: Texture assigned: ", portrait.resource_path)
	print("Portrait System: Position: ", character_portrait.position)
	print("Portrait System: Size: ", character_portrait.size)
	print("Portrait System: Visible: ", character_portrait.visible)

	await get_tree().process_frame  # let layout settle
	print("--- PORTRAIT DIAG ---")
	print("Layer visible: ", visible, " | layer: ", layer)
	print("Layer offset/scale: ", offset, " / ", scale,
		" | follow_viewport: ", follow_viewport_enabled)
	print("Visible in tree: ", character_portrait.is_visible_in_tree())
	print("Global rect: ", character_portrait.get_global_rect())
	print("Viewport rect: ", get_viewport().get_visible_rect())
	print("Modulate: ", character_portrait.modulate,
		" | self: ", character_portrait.self_modulate)
	print("Texture size: ", portrait.get_size(),
		" | expand/stretch: ", character_portrait.expand_mode,
		" / ", character_portrait.stretch_mode)


func _hide_portrait() -> void:
	print("Portrait System: HIDE REQUESTED")

	character_portrait.visible = false
	character_portrait.texture = null
