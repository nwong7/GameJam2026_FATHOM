class_name EvidenceButton
extends Button

@export var evidence: Evidence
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
