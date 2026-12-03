class_name SceneChangeButton
extends UIButton

@export var fileName:String = "world"

func _on_pressed() -> void:
	call_deferred("switch_scene")


func switch_scene():
	var tree = Engine.get_main_loop() as SceneTree
	var path = "res://areas/" + fileName + ".tscn"
	tree.change_scene_to_file(path)
