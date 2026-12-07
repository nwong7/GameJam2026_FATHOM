
extends TextureRect

var dragging: bool = false
var drag_offset: Vector2 = Vector2.ZERO


func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.pressed:
				if get_global_rect().has_point(get_global_mouse_position()):
					dragging = true

					drag_offset = (
						get_global_mouse_position() - global_position
					)

					get_viewport().set_input_as_handled()

			else:
				if dragging:
					dragging = false
					get_viewport().set_input_as_handled()


	elif event is InputEventMouseMotion and dragging:

		var viewport_size := get_viewport().get_visible_rect().size

		var max_x := maxf(0.0, viewport_size.x - size.x)
		var max_y := maxf(0.0, viewport_size.y - size.y)

		var new_position := get_global_mouse_position() - drag_offset

		# Restrict movement to the visible screen.
		global_position = Vector2(
			clampf(new_position.x, 0.0, max_x),
			clampf(new_position.y, 0.0, max_y)
		)

		get_viewport().set_input_as_handled()
