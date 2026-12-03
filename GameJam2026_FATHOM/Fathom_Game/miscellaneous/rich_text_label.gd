extends RichTextLabel

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if visible:
			visible = false
		else:
			visible = true
