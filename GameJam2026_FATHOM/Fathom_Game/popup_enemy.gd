
class_name PopupEnemy
extends Control

signal clicked(popup: PopupEnemy)

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	custom_minimum_size = Vector2(120, 120)
	size = custom_minimum_size

	sprite.centered = true
	sprite.position = size / 2.0
	sprite.play("idle")
	sprite.pause()


func advance_frame() -> void:
	var frame_count: int = sprite.sprite_frames.get_frame_count("idle")
	sprite.frame = (sprite.frame + 1) % frame_count


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			clicked.emit(self)
			accept_event()

func set_frames(frames: SpriteFrames) -> void:
	sprite.sprite_frames = frames
	sprite.play("idle")
	sprite.pause()

	var frame_texture: Texture2D = sprite.sprite_frames.get_frame_texture("idle", 0)
	var frame_size: Vector2 = frame_texture.get_size()

	var fit_scale: float = minf(
		110.0 / frame_size.x,
		110.0 / frame_size.y
	)

	sprite.scale = Vector2.ONE * fit_scale
	sprite.frame = 0
