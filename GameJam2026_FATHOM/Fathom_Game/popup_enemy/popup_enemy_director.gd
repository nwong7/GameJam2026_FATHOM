
class_name PopupEnemyDirector
extends Node

const POPUP_SCENE: PackedScene = preload("res://popup_enemy/popup_enemy.tscn")
const ENEMY_SCENE: PackedScene = preload("res://popup_enemy/popup_enemy.tscn")

var popup_frames: SpriteFrames
var current_night: int = 1

@export_group("Appearance")
@export var starting_chance: float = 0.10
@export var chance_increase_per_night: float = 0.05
@export var maximum_chance: float = 0.30

@export_group("Difficulty")
@export var starting_time_limit: float = 5.0
@export var time_reduction_per_night: float = 0.4
@export var minimum_time_limit: float = 2.5
@export var sanity_penalty: float = 10.0

@export_group("Full Screen")
@export var fullscreen_duration: float = 0.8
@export var fullscreen_speed: float = 12.0

@onready var sequence_timer: Timer = $SequenceTimer
@onready var popup_container: Control = $PopupLayer/Screen/PopupContainer
@onready var fullscreen_enemy: AnimatedSprite2D = $PopupLayer/Screen/FullScreenEnemy

var main: Main
var jumpscare: JumpscareOverlay

var active_night: bool = false
var encounter_active: bool = false
var resolving: bool = false

var click_count: int = 0
var popups: Array[PopupEnemy] = []

var session_id: int = 0


func _ready() -> void:
	main = get_parent() as Main
	jumpscare = main.get_node("JumpscareOverlay") as JumpscareOverlay

	fullscreen_enemy.visible = false
	fullscreen_enemy.centered = true
	
	var source_enemy: Node = ENEMY_SCENE.instantiate()
	var source_sprite: AnimatedSprite2D = source_enemy.get_node("AnimatedSprite2D")

	popup_frames = source_sprite.sprite_frames
	source_enemy.free()

	fullscreen_enemy.sprite_frames = popup_frames

	sequence_timer.timeout.connect(_on_sequence_timeout)

	NightManager.night_start.connect(_on_night_start)
	NightManager.night_end.connect(_on_night_end)


func _on_night_start(night_number: int) -> void:
	session_id += 1
	current_night = night_number
	active_night = night_number >= 1


func _on_night_end(_night_number: int) -> void:
	stop_encounters()


func try_menu_closed() -> void:
	if not active_night:
		return

	if encounter_active or resolving:
		return

	if not ResourceLoader.exists("res://enemy/PopupEnemy.tscn"):
		push_error("PopupEnemyDirector: PopupEnemy.tscn could not be found.")
		return

	var night_level: int = maxi(0, NightManager.night - 2)

	var chance: float = minf(
		maximum_chance,
		starting_chance + night_level * chance_increase_per_night
	)

	if randf() > chance:
		return

	_start_encounter()


func _start_encounter() -> void:
	encounter_active = true
	resolving = false
	click_count = 0
	popups.clear()

	var night_level: int = maxi(0, NightManager.night - 2)

	var time_limit: float = maxf(
		minimum_time_limit,
		starting_time_limit - night_level * time_reduction_per_night
	)

	sequence_timer.wait_time = time_limit
	_spawn_popup()
	sequence_timer.start()


func _spawn_popup() -> void:
	var popup := POPUP_SCENE.instantiate() as PopupEnemy
	if popup == null:
		push_error("PopupEnemyDirector: Popup scene must have PopupEnemy as its root.")
		return

	popup_container.add_child(popup)
	popup.set_frames(popup_frames)

	var viewport_size: Vector2 = get_viewport().get_visible_rect().size

	popup.position = Vector2(
		randf_range(0.0, maxf(0.0, viewport_size.x - popup.size.x)),
		randf_range(0.0, maxf(0.0, viewport_size.y - popup.size.y))
	)

	popup.clicked.connect(_on_popup_clicked)
	popups.append(popup)


func _on_popup_clicked(_popup: PopupEnemy) -> void:
	if not encounter_active or resolving:
		return

	click_count += 1

	# Advance every existing popup by one animation frame.
	for popup in popups:
		if is_instance_valid(popup):
			popup.advance_frame()

	# Play the existing impact blackout effect.
	if jumpscare != null and is_instance_valid(jumpscare):
		jumpscare.play_impact_flash()

	# Clicks 1 through 7 create additional popups.
	if click_count <= 7:
		_spawn_popup()
		return

	# Click 8 completes the eight-popup sequence.
	if click_count == 8:
		return

	# Click 9 triggers the full-screen challenge.
	if click_count >= 9:
		var survived: bool = sequence_timer.time_left > 0.0
		sequence_timer.stop()
		await _finish_encounter(survived)


func _on_sequence_timeout() -> void:
	if not encounter_active or resolving:
		return

	# Timeout means the player did not complete the sequence in time.
	await _finish_encounter(false)


func _finish_encounter(survived: bool) -> void:
	if resolving:
		return

	resolving = true
	encounter_active = false

	var my_session: int = session_id

	sequence_timer.stop()
	_clear_popups()

	# Show the full-screen enemy.
	var viewport_size: Vector2 = get_viewport().get_visible_rect().size
	fullscreen_enemy.position = viewport_size / 2.0

	var frame_texture: Texture2D = popup_frames.get_frame_texture("idle", 0)
	var frame_size: Vector2 = frame_texture.get_size()

	var cover_scale: float = maxf(
		viewport_size.x / frame_size.x,
		viewport_size.y / frame_size.y
	)

	fullscreen_enemy.scale = Vector2.ONE * cover_scale
	fullscreen_enemy.speed_scale = fullscreen_speed
	fullscreen_enemy.visible = true
	fullscreen_enemy.play("idle")

	# The full-screen intrusion lasts briefly.
	await get_tree().create_timer(fullscreen_duration).timeout

	if not is_inside_tree() or my_session != session_id:
		return

	fullscreen_enemy.stop()
	fullscreen_enemy.visible = false

	encounter_active = false
	resolving = false
	click_count = 0

	# Only a failed/expired sequence increases sanity.
	if not survived:
		main.player.mood_change.emit(sanity_penalty)


func _clear_popups() -> void:
	for popup in popups:
		if is_instance_valid(popup):
			popup.queue_free()

	popups.clear()


func stop_encounters() -> void:
	session_id += 1

	active_night = false
	encounter_active = false
	resolving = false
	click_count = 0

	sequence_timer.stop()
	_clear_popups()

	fullscreen_enemy.stop()
	fullscreen_enemy.visible = false
