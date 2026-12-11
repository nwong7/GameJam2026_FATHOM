class_name SanityBar
extends UIButton

var ui_initial_pos: Vector2
var ui_slide_offset: Vector2 = Vector2(0, -100)
var ui_slide_time: float = 0.5

func _ready() -> void:
	ui_initial_pos = global_position


func _on_mouse_entered() -> void:
	ui_slide_in()

func _on_mouse_exited() -> void:
	ui_slide_out()

func ui_slide_in() -> void:
	if global_position != ui_initial_pos:
		global_position = ui_initial_pos
		
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position + ui_slide_offset, ui_slide_time).set_ease(Tween.EASE_OUT)

func ui_slide_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", ui_initial_pos, ui_slide_time).set_ease(Tween.EASE_OUT)
