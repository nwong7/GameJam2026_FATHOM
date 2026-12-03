class_name SplashScreen
extends Control

@onready var instruction: Label = $Instruction


func _process(delta: float) -> void:
	if Input.is_anything_pressed():
		slide_out()

func slide_out() -> void:
	_play($"../Audio/Bubbles")
	_play($"../Audio/Static")
	
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position - Vector2(0, 20000), 4).set_ease(Tween.EASE_OUT)
	tween.finished.connect(_after_slide)


func _after_slide() -> void:
	visible = false
	$"../TextureRect".visible = false
	$"../Audio/Static".stop()
	queue_free()

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()


func _on_blink_timer_timeout() -> void:
	if instruction.visible:
		instruction.visible = false
	else:
		instruction.visible = true
