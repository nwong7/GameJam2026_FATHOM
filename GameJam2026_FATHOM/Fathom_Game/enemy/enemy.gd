class_name Enemy
extends Area2D

signal clicked(enemy: Enemy)
signal expired(enemy: Enemy)

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var lifetime_seconds: float = 8.0


var interaction_locked: bool = false
var timeout_timer: Timer


func _ready() -> void:
	input_event.connect(_on_input_event)
	sprite.animation_finished.connect(_on_animation_finished)
	sprite.scale = Vector2(0.35, 0.35)
	sprite.speed_scale = 2.0
	add_to_group("enemies")
	timeout_timer = Timer.new()
	timeout_timer.one_shot = true
	timeout_timer.wait_time = lifetime_seconds
	timeout_timer.timeout.connect(_on_timeout)
	add_child(timeout_timer)

	# Begin with the enemy emerging from the water.
	sprite.play("appearance")


func _on_animation_finished() -> void:
	if sprite.animation == "appearance":
		sprite.play("idle")


func start_timeout() -> void:
	timeout_timer.start()


func stop_timeout() -> void:
	timeout_timer.stop()


func _on_input_event(
	_viewport: Node,
	event: InputEvent,
	_shape_idx: int
) -> void:
	if interaction_locked:
		return
	if not FishingManager.is_idle():
		return

	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			interaction_locked = true
			stop_timeout()
			get_viewport().set_input_as_handled()
			clicked.emit(self)


func _on_timeout() -> void:
	if interaction_locked:
		return

	interaction_locked = true
	expired.emit(self)


func play_dive() -> void:
	interaction_locked = true
	stop_timeout()

	sprite.play("dive")
	await sprite.animation_finished

	queue_free()

func play_dive2() -> void:
	interaction_locked = true
	stop_timeout()

	sprite.play("dive2")
	await sprite.animation_finished

func remove_enemy() -> void:
	interaction_locked = true
	stop_timeout()
	queue_free()
