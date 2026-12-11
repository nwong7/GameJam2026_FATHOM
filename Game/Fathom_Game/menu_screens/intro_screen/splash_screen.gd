class_name SplashScreen
extends Control
## Handles the transition on the intro/splash screen

var is_triggered: bool = false  # flipped after inital transition, so it doesn't retrigger

@onready var divider: TextureRect = $"../SolidBlack"

func _process(_delta: float) -> void:
	if not is_triggered && Input.is_action_just_pressed("cast"):
		slide_out()
		is_triggered = true

func slide_out() -> void:
	_play($"../Audio/Bubbles")
	
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position - Vector2(0, 20000), 4).set_ease(Tween.EASE_OUT)
	tween.finished.connect(_after_slide)

func _after_slide() -> void:
	visible = false
	var tween = get_tree().create_tween()
	tween.tween_property(divider, "modulate", Color(0, 0, 0, 0), 0.5).set_ease(Tween.EASE_OUT)
	tween.finished.connect(_after_fade)

func _after_fade() -> void:
	visible = false
	divider.visible = false

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()
