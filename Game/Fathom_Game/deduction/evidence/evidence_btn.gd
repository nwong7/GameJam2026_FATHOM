class_name EvidenceButton
extends Button
## Handles the sound fx that play when an evidence button is pressed
## and two essential vars

# the Evidence resource this button holds
@export var evidence: Evidence

# a flag that is flipped once this button as given clues
var given_clues: bool = false

func _ready() -> void:
	icon = evidence.icon

func _on_mouse_entered() -> void:
	_play($Audio/Hover)

func _on_pressed() -> void:
	_play($Audio/Select)

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
