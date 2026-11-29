extends Sprite2D

var move_distance = 50
var move_time = 1.0

@onready var bar = $"../outside"
@onready var icon: NinePatchRect = $NinePatchRect


func _ready() -> void:
	randomize()

func _on_timer_timeout() -> void:
	var direction = randi_range(-1, 1)

	if direction == 0:
		return

	# Calculate the bar's top and bottom edges
	var bar_half_height = bar.texture.get_height() * bar.scale.y / 2.0
	var bar_top = bar.position.y - bar_half_height
	var bar_bottom = bar.position.y + bar_half_height

	# Account for the fish's height
	var fish_half_height = 2
	if icon.texture:
		fish_half_height = icon.texture.get_height() * scale.y / 2.0

	
	var target_position = position
	target_position.y = randf_range(bar_top + fish_half_height,
		bar_bottom - fish_half_height
		)
	
	var t = create_tween()
	t.tween_property(self, "position", target_position, move_time)
