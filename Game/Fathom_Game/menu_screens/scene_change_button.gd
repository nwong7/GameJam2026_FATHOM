class_name SceneChangeButton
extends UIButton
## Switches scenes to the main game when the start
## button pressed

@export var fileName: String = "world"

@onready var intro_screen: Control = $".."

func _on_pressed() -> void:
	_play($"../../Audio/Static")
	var tween = get_tree().create_tween()
	tween.tween_property(intro_screen, "modulate", Color(0, 0, 0, 0), 0.5).set_ease(Tween.EASE_OUT)
	tween.finished.connect(switch_scene)

func switch_scene():
	var tree = Engine.get_main_loop() as SceneTree
	var path = "res://areas/" + fileName + ".tscn"
	tree.change_scene_to_file(path)
