class_name UIButton
extends Button
## A general class for UIButtons
## that emit a sound and grow when hovered and clicked

@export var hover_sound: AudioStreamPlayer
@export var press_sound: AudioStreamPlayer

func _ready() -> void:
	connect("mouse_entered", _on_hover_on)
	connect("mouse_exited", _on_hover_off)
	connect("pressed", _on_press)
	
func _on_hover_on() -> void:
	_play(hover_sound)
	scale = Vector2(1.05, 1.05)
	
func _on_hover_off() -> void:
	scale = Vector2(1, 1)
	
func _on_press() -> void:
	_play(press_sound)

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
