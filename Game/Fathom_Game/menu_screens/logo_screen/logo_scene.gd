class_name LogoScene
extends Control
## Handles the logo sequence
## plays logo sound and switches to the intro scene after

@onready var logo: TextureRect = $Logo
@onready var label: Label = $Label

func _ready() -> void:
	_play($Audio/LogoSound)

func _on_name_timer_timeout() -> void:
	logo.visible = true
	
func _on_game_timer_timeout() -> void:
	label.visible = true

func _on_logo_sound_finished() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "modulate", Color(0, 0, 0, 1), 0.5).set_ease(Tween.EASE_OUT)
	tween.finished.connect(switch_scene)
	
func switch_scene():
	var tree = Engine.get_main_loop() as SceneTree
	var path = "res://menu_screens/intro_screen/intro_scene.tscn"
	tree.change_scene_to_file(path)

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
