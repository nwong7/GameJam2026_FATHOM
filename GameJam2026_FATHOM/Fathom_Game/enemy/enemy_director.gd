
class_name EnemyDirector
extends Node

@export_group("Enemy Spawning")
const ENEMY_SCENE: PackedScene = preload("res://enemy/enemy.tscn")
@export var enemies_per_swarm: int = 3
@export var spawn_gap: float = 1.5
@export var swarm_interval_min: float = 25.0
@export var swarm_interval_max: float = 40.0
@export var warning_delay: float = 2.5
@export var enemy_timeout: float = 8.0

@export_group("Enemy QTE")
@export var enemy_bar_speed: float = 220.0
@export var enemy_target_size: float = 24.0

@export_group("Failure")
@export var sanity_penalty: float = 10.0

@export_group("Audio")
@export var warning_sound: AudioStream

@export_group("Enemy Spawn Area")
@export var enemy_spawn_left: float = 150.0
@export var enemy_spawn_right: float = 1000.0
@export var enemy_spawn_top: float = 350.0
@export var enemy_spawn_bottom: float = 600.0

var warning_player: AudioStreamPlayer

var active_night: bool = false
var current_enemy: Enemy
var failure_in_progress: bool = false
var session_id: int = 0

var main: Main
var qte: FishingQTEMovingBar
var jumpscare: JumpscareOverlay


func _ready() -> void:
	main = get_parent() as Main
	qte = main.get_node("CanvasLayer/HardikFishing/QTE/MovingBar") as FishingQTEMovingBar
	jumpscare = main.get_node("JumpscareOverlay") as JumpscareOverlay

	warning_player = AudioStreamPlayer.new()
	warning_player.stream = warning_sound
	add_child(warning_player)

	qte.enemy_qte_finished.connect(_on_enemy_qte_finished)

	NightManager.night_start.connect(_on_night_start)
	NightManager.night_end.connect(_on_night_end)


func _on_night_start(night_number: int) -> void:
	session_id += 1
	active_night = night_number >= 2
	failure_in_progress = false
	current_enemy = null

	if not active_night:
		return

	_run_encounters(session_id)


func _on_night_end(_night_number: int) -> void:
	stop_encounters()

func _run_encounters(my_session: int) -> void:
	while _session_is_active(my_session):
		var interval := randf_range(
			swarm_interval_min,
			swarm_interval_max
		)

		await get_tree().create_timer(interval).timeout

		if not _session_is_active(my_session):
			return

		# Do not interrupt fishing or another minigame.
		while _session_is_active(my_session) and not FishingManager.is_idle():
			await get_tree().create_timer(0.5).timeout

		if not _session_is_active(my_session):
			return

		# Warn the player before the swarm arrives.
		await _play_glitch_warning(my_session)
		if not _session_is_active(my_session):
			return

		await get_tree().create_timer(warning_delay).timeout

		if not _session_is_active(my_session):
			return

		await _spawn_swarm(my_session)


func _spawn_swarm(my_session: int) -> void:
	for i in range(enemies_per_swarm):
		if not _session_is_active(my_session):
			return

		while _session_is_active(my_session) and not FishingManager.is_idle():
			await get_tree().create_timer(0.5).timeout

		if not _session_is_active(my_session):
			return

		var enemy := ENEMY_SCENE.instantiate() as Enemy
		if enemy == null:
			push_error("EnemyDirector: Enemy scene could not be instantiated.")
			return

		enemy.lifetime_seconds = enemy_timeout
		main.add_child(enemy)

		enemy.global_position = Vector2(
			randf_range(enemy_spawn_left, enemy_spawn_right),
			randf_range(enemy_spawn_top, enemy_spawn_bottom)
		)

		enemy.clicked.connect(_on_enemy_clicked)
		enemy.expired.connect(_on_enemy_expired)

		current_enemy = enemy
		enemy.start_timeout()

		# Wait until this enemy is resolved before spawning another.
		await enemy.tree_exited

		if not _session_is_active(my_session):
			return

		current_enemy = null

		if i < enemies_per_swarm - 1:
			await get_tree().create_timer(_get_spawn_gap()).timeout


func _on_enemy_clicked(enemy: Enemy) -> void:
	if not active_night:
		return

	if enemy != current_enemy or not FishingManager.is_idle():
		return

	enemy.stop_timeout()

	main.hardik_fishing.global_position = enemy.global_position.clamp(
		Vector2(0, 455.0),
		Vector2(2000, 2000)
	)

	main.rod.can_cast = false
	main.rod.line_2d.hide()

	qte.begin_enemy_qte(enemy_bar_speed, enemy_target_size)


func _on_enemy_qte_finished(success: bool) -> void:
	if current_enemy == null or not is_instance_valid(current_enemy):
		FishingManager.set_state(FishingManager.State.IDLE)
		return

	if success:
		await _resolve_enemy_success()
	else:
		await _resolve_enemy_failure(current_enemy)


func _on_enemy_expired(enemy: Enemy) -> void:
	if enemy != current_enemy:
		return

	if failure_in_progress:
		return

	await _resolve_enemy_failure(enemy)


func _resolve_enemy_success() -> void:
	var enemy := current_enemy

	FishingManager.set_state(FishingManager.State.IDLE)
	main.rod.can_cast = NightManager.running
	main.rod.line_2d.hide()

	if enemy != null and is_instance_valid(enemy):
		await enemy.play_dive()


func _resolve_enemy_failure(enemy: Enemy) -> void:
	if failure_in_progress:
		return

	failure_in_progress = true
	var failure_session: int = session_id

	FishingManager.set_state(FishingManager.State.IDLE)
	main.rod.can_cast = NightManager.running
	main.rod.line_2d.hide()

	if enemy != null and is_instance_valid(enemy):
		await enemy.play_dive2()

	if not _session_is_active(failure_session):
		return
	
	if jumpscare != null and is_instance_valid(jumpscare):
		await jumpscare.play_jumpscare()

	if not _session_is_active(failure_session):
		return

	if jumpscare != null and is_instance_valid(jumpscare):
		await jumpscare.play_impact_flash()

	if not _session_is_active(failure_session):
		return

	if enemy != null and is_instance_valid(enemy):
		enemy.remove_enemy()

	current_enemy = null
	failure_in_progress = false

	main.player.mood_change.emit(sanity_penalty)


func _session_is_active(my_session: int) -> bool:
	return (
		is_inside_tree()
		and active_night
		and session_id == my_session
	)
	
func _play_glitch_warning(my_session: int) -> void:
	if warning_sound == null:
		return

	for i in range(5):
		if not _session_is_active(my_session):
			warning_player.stop()
			return

		warning_player.stop()
		warning_player.play()

		# Allow only a short fragment of the sound to play.
		await get_tree().create_timer(0.12).timeout

		warning_player.stop()

		# Brief silence between repetitions.
		await get_tree().create_timer(0.06).timeout
		

func _get_spawn_gap() -> float:
	var night_level := maxi(0, NightManager.night - 2)

	return maxf(
		0.6,
		spawn_gap - (night_level * 0.15)
	)

func stop_encounters() -> void:
	active_night = false
	session_id += 1

	if warning_player != null:
		warning_player.stop()

	if qte != null and is_instance_valid(qte):
		if qte.is_enemy_qte:
			qte.cancel_enemy_qte()

	if current_enemy != null and is_instance_valid(current_enemy):
		current_enemy.remove_enemy()

	current_enemy = null
	failure_in_progress = false
