class_name SettingsButton
extends UIButton

@export var fileName:String = "Settings_Scene"

func _on_pressed() -> void:
	call_deferred("switch_scene")

func switch_scene():
	var path = "res://menu_screens/" + fileName + ".tscn"
	ScenePHoldManager.push_scene(path)
