class_name Cutscene3D
extends Node3D

@export_file("*.tscn") var next_scene_path: String

func _on_scene_anim_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file(next_scene_path)
