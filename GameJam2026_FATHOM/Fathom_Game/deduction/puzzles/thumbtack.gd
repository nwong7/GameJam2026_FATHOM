class_name Thumbtack
extends TextureRect

func _ready() -> void:
	var color: int = randi_range(1, 5)
	
	match color:
		1:
			modulate = Color.WHITE
		2:
			modulate = Color.INDIAN_RED
		3:
			modulate = Color.DARK_BLUE
		4:
			modulate = Color.YELLOW
		5:
			modulate = Color.WEB_GREEN
