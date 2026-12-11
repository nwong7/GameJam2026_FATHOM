class_name SettingsButton
extends UIButton
## Switches to the settings screen when the settings
## button pressed

## Currently broken

@export var fileName:String = "Settings_Scene"

func _on_pressed() -> void:
	call_deferred("switch_scene")

func switch_scene():
	var path = "res://menu_screens/" + fileName + ".tscn"
	ScenePHoldManager.push_scene(path)
