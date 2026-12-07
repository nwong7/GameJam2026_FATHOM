
class_name JumpscareOverlay
extends CanvasLayer

signal jumpscare_finished

@onready var sprite: AnimatedSprite2D = $Control/AnimatedSprite2D
@onready var black_overlay: ColorRect = $Control/BlackOverlay

var flash_tween: Tween

func _ready() -> void:
	visible = false
	sprite.position = get_viewport().get_visible_rect().size / 2.0
	sprite.speed_scale = 1.0
	
	black_overlay.color.a = 0.0

	sprite.animation_finished.connect(_on_animation_finished)


func play_jumpscare() -> void:
	visible = true
	sprite.play("jumpscare")
	await jumpscare_finished
	visible = false

func play_impact_flash() -> void:
	if not is_inside_tree():
		return
	visible = true
	if flash_tween != null and flash_tween.is_running():
		flash_tween.kill()
	black_overlay.color.a = 0.0
	flash_tween = get_tree().create_tween()
	if flash_tween == null:
		return
	flash_tween.tween_property(
		black_overlay,
		"color:a",
		0.85,
		0.07
	)
	flash_tween.tween_property(
		black_overlay,
		"color:a",
		0.0,
		0.25
	)
	await flash_tween.finished

	if is_inside_tree():
		visible = false

func _on_animation_finished() -> void:
	if sprite.animation == "jumpscare":
		jumpscare_finished.emit()
