extends Node3D

func _ready() -> void:
	await get_tree().create_timer(5.8).timeout
	$AnimationPlayer.play("Cutscene")
