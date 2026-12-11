class_name Main
extends Node2D
## The primary class for managing the gameplay loop
## Responsible for:
##      spawning sparkles, 
##      opening/closing menus
##      triggering specific endings

## called whenever a sparkle is clicked
@warning_ignore("unused_signal")
signal align_minigames(pos: Vector2)

## Sanity events
## Background Warning
const NORMAL_BACKGROUND: Texture2D = preload("res://areas/sprites/bg_color.png")
const WARNING_BACKGROUND_1: Texture2D = preload("res://areas/sprites/bg_color-warn.png")
const WARNING_BACKGROUND_2: Texture2D = preload("res://areas/sprites/bg_color-warn2.png")

const RAPID_CAST_THRESHOLD: int = 5
const RAPID_CAST_INTERVAL: float = 0.75
const WARNING_RESET_DELAY: float = 0.45
const WARNING_FLASH_INTERVAL: float = 0.2

## vars for casting bounds
const casting_bound_top: float = 320
const casting_bound_bottom: float = 630
const casting_bound_left: float = 70
const casting_bound_right: float = 1120


var sparkle_scene: PackedScene = preload("uid://ba6ubpiblmm01")

## vars to keep track of casts
var cast_count: int = 0
const CAST_LIMIT: int = 15
var cast_limit: int = CAST_LIMIT
var bonus_casts: int = 0

var _epic_rarity_chance: float = 10
var _rare_rarity_chance: float = 30

var ending_triggered: bool = false
var pending_ending: String = ""
var evidence_ending = false

var rapid_cast_count: int = 0
var last_cast_time_msec: int = -1

## Sanity event vars
var warning_active: bool = false
var warning_flash_state: bool = false

var warning_reset_timer: Timer
var warning_flash_timer: Timer

## moon traveling
var moon_start_y: float = -320      # starting pos of moon
var moon_end_y: float = -40        # end pos of moon

## minigame refs
@onready var hardik_fishing: Node2D = $CanvasLayer/HardikFishing
@onready var reeling_game: ReelingGameMain = $CanvasLayer/ReelingGame
## ui menu refs
@onready var inventory: Inventory = %Inventory
@onready var detective_window: DetectiveWindow = %DetectiveWindow
@onready var cast_label: Label = $CanvasLayer/CastingCounter/Label
@onready var coin_label: Label = %CoinLabel
@onready var switch_menu_buttons: Control = $CanvasLayer/SwitchMenuButtons
@onready var analog_clock: AnalogClock = $NightOverlay/Clock/AnalogClock
@onready var help_popup: HelpPopup = $CanvasLayer/HelpPopUp
@onready var night_overlay: CanvasLayer = $NightOverlay
@onready var night_clock: Control = $NightOverlay/Clock
@onready var tutorial: TutorialManager = get_node_or_null("TutorialManager")
## timer refs
@onready var sparkle_spawn_timer: Timer = $SparkleSpawnTimer
@onready var evidence_spawn_timer: Timer = $EvidenceSpawnTimer
## player refs
@onready var player: Player = %Player
@onready var rod: Rod = $Rod
## Sanity Events
## background warning
@onready var background: TextureRect = $BG/Color
## water enemy system
@onready var enemy_director: EnemyDirector = $EnemyDirector
@onready var moon: Control = $BG/Moon

func _ready() -> void:
	# Set the normal background
	background.texture = NORMAL_BACKGROUND

	# Create warning reset timer
	warning_reset_timer = Timer.new()
	warning_reset_timer.one_shot = true
	warning_reset_timer.wait_time = WARNING_RESET_DELAY
	add_child(warning_reset_timer)
	warning_reset_timer.timeout.connect(_stop_warning)

	# Create background flashing timer
	warning_flash_timer = Timer.new()
	warning_flash_timer.wait_time = WARNING_FLASH_INTERVAL
	add_child(warning_flash_timer)
	warning_flash_timer.timeout.connect(_on_warning_flash_timeout)

	# Hide menu screens by default
	inventory.visible = false
	detective_window.visible = false
	
	player.mood_change.connect(_on_player_mood_change)
	
	# Set up the FishingManager
	FishingManager.set_state(FishingManager.State.IDLE)
	FishingManager.state_changed.connect(_on_fishing_state_changed)
	
	# Set up the NightManager
	NightManager.max_nights.connect(_trigger_ending.bind("res://3d_cutscene_files/scenes/3d_cutscene.tscn"))
	NightManager.night = 1
	night_overlay.reset_requested.connect(_reset_world)
	NightManager.night_end.connect(_stop_activity)
	NightManager.start_night()
	player.coins_change.connect(_on_player_coins_change)
	_on_player_coins_change(player.coins)
	if tutorial and NightManager.night == 1:
		tutorial.begin()
	
	# Set up the Evidence Database
	EvidenceDatabase.current_puzzle_database = EvidenceDatabase.puzzle_1_database

func _process(_delta:float) -> void:
	_set_moon(clampf(NightManager.get_smooth_minutes() / NightManager.TOTAL_MINUTES, 0.0, 1.0))
	
	# Hide the clocks and popups if another menu is open
	var screen_open := inventory.visible or detective_window.visible
	analog_clock.visible = not screen_open
	night_clock.visible = not screen_open
	help_popup.visible = not screen_open
	
	## Input Actions
	
	if Input.is_action_just_pressed("open_inventory"):
		toggle_inventory()

	if Input.is_action_just_pressed("open_detective_window"):
		toggle_detective_window()
	
	## [Testing Shortcut]
	# Used to automatically add items to the inventory
	#if Input.is_action_just_pressed("ui_accept"):
		#generate_evidence()
		#var database_selected = ItemDatabase.creepy_epic_item_database
		#var new_item := database_selected.pick_random().duplicate() as Item
		#inventory._on_new_item_added(new_item)

func _unhandled_input(event: InputEvent) -> void:
	if OS.is_debug_build() and event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_N:
		NightManager.end_night()

## generates a new sparkle with a random fishable item
func generate() -> void:
	
	# Create new sparkle object
	var sparkle_spawn_point: Vector2 = Vector2(randf_range(casting_bound_left, casting_bound_right), randf_range(casting_bound_top, casting_bound_bottom))
	var sparkle := sparkle_scene.instantiate() as Node2D
	
	# Determine if we can use creepy and normal or only normal items
	var use_creepy = false
	if player.mood >= 40:
		if randi_range(0, 2) > 0:
			use_creepy = true
	
	# Determine what rarity this item should be
	var rarity_percent = randi_range(0, 100)
	var database_selected:Array
	
	if rarity_percent >= 100 - _epic_rarity_chance:
		if use_creepy:
			database_selected = ItemDatabase.creepy_epic_item_database
		else:
			database_selected = ItemDatabase.normal_epic_item_database
			
	elif rarity_percent >= 100 - _epic_rarity_chance - _rare_rarity_chance:
			if use_creepy:
				database_selected = ItemDatabase.creepy_rare_item_database
			else:
				database_selected = ItemDatabase.normal_rare_item_database
	else:
			if use_creepy:
				database_selected = ItemDatabase.creepy_common_item_database
			else:
				database_selected = ItemDatabase.normal_common_item_database

	# Create a new sparkle instance with an item of the right rarity
	var new_item := database_selected.pick_random().duplicate() as Item
	new_item.size = clampi(new_item.size + randi_range(-new_item.size * 2, new_item.size * 2), 1, 200)
	sparkle.item = new_item
	
	# Add sparkle to the scene tree
	get_tree().current_scene.add_child(sparkle)
	sparkle.global_position = sparkle_spawn_point

## generates a new sparkle with the next piece of evidence
func generate_evidence() -> void:
	
	# if there is no more evidence to collect for the current puzzle, don't spawn anything
	if EvidenceDatabase.num_evidence_collected >= EvidenceDatabase.current_puzzle_database.size():
		return
	
	# Create a new sparkle instance
	var sparkle_spawn_point: Vector2 = Vector2(randf_range(casting_bound_left, casting_bound_right), randf_range(casting_bound_top, casting_bound_bottom))
	var sparkle := sparkle_scene.instantiate() as Node2D
	var new_item := ItemDatabase.evidence_item_database[EvidenceDatabase.num_evidence_collected].duplicate() as Item
	sparkle.item = new_item
	
	# Add sparkle to the scene tree
	get_tree().current_scene.add_child(sparkle)
	sparkle.global_position = sparkle_spawn_point
	
	
# Every 1-4 seconds, spawn a new sparkle with a fishable item
func _on_sparkle_spawn_timer_timeout() -> void:
	generate()
	sparkle_spawn_timer.wait_time = randf_range(1, 4)

# Every 20 seconds, spawn a new sparkle with evidence
# If the puzzle has been solved, trigger the happy ending instead
func _on_evidence_spawn_timer_timeout() -> void:
	if evidence_ending == true:
		_trigger_ending("res://endings/ending_happy.tscn")
	else:
		generate_evidence()

func count_cast() -> void:
	cast_count += 1
	
	if cast_count > cast_limit:
		return
		
	cast_label.text = "Casts\n{0}/{1}".format([cast_limit - cast_count, cast_limit])
	
	# Detect rapid consecutive casts
	var current_time := Time.get_ticks_msec()
	if last_cast_time_msec >= 0:
		var time_since_last_cast := float(current_time - last_cast_time_msec) / 1000.0
		if time_since_last_cast <= RAPID_CAST_INTERVAL:
			rapid_cast_count += 1
		else:
			rapid_cast_count = 1
	else:
		rapid_cast_count = 1
	last_cast_time_msec = current_time
	# Activate warning after enough rapid casts
	if rapid_cast_count >= RAPID_CAST_THRESHOLD:
		if not warning_active:
			_start_warning()
		# Keep warning active while rapid casting continues
		warning_reset_timer.start()
	if (cast_count == cast_limit and player.mood < 100):
		$NightOverlay._on_night_end(NightManager.night)

# If the player's mood every fills to the maximum, trigger the insanity ending
func _on_player_mood_change(_value: float) -> void:
	if player.mood >= 100:
		_trigger_ending("res://endings/ending_insane.tscn")

func _on_player_coins_change(value: int) -> void:
	coin_label.text = "Coins\n{0}".format([value])

func _trigger_ending(scene_path: String) -> void:
	# Stop water enemy encounters before transitioning
	enemy_director.stop_encounters()

	if not FishingManager.is_idle():
		pending_ending = scene_path
		return
	if ending_triggered:
		return
	ending_triggered = true
	sparkle_spawn_timer.stop()
	evidence_spawn_timer.stop()
	get_tree().change_scene_to_file(scene_path)


# Freeze the world while a fishing minigame is running
func _on_fishing_state_changed(new_state: int) -> void:
	var idle : bool = new_state == FishingManager.State.IDLE
	if (idle and not NightManager.running):
		rod.can_cast = false
		
	sparkle_spawn_timer.paused = not idle
	evidence_spawn_timer.paused = not idle
	player.is_fishing = not idle

	if not idle:
		inventory.visible = false
		return

	if pending_ending != "":
		var path := pending_ending
		pending_ending = ""
		_trigger_ending(path)

# stop any casting once night ends
func _stop_activity(_night: int) -> void:
	sparkle_spawn_timer.stop()
	evidence_spawn_timer.stop()
	rod.can_cast = false
	for c in get_children():
		if c is Sparkle:
			c.queue_free()

# reset cast count after each night
func _reset_world() -> void:
	cast_count = 0
	cast_limit = CAST_LIMIT + bonus_casts
	bonus_casts = 0
	cast_label.text = "Casts\n{0}/{1}".format([cast_limit, cast_limit])
	rod.can_cast = true
	sparkle_spawn_timer.start()
	evidence_spawn_timer.start()

## Hides/shows the inventory menu
func toggle_inventory() -> void:
	# if the player is curently fishing, they can't open a menu
	if not FishingManager.is_idle():
		return
		
	detective_window.visible = false
		
	if inventory.visible:
		inventory.ui_drop_out()
		rod.can_cast = true
	else:
		inventory.visible = true
		rod.can_cast = false
		inventory.reset()

## Hides/shows the detective window
func toggle_detective_window() -> void:
	# if the player is curently fishing, they can't open a menu
	if player.is_fishing:
		return
		
	inventory.visible = false
		
	if detective_window.visible:
		detective_window.ui_drop_out()
		rod.can_cast = true
	else:
		rod.can_cast = false
		detective_window.visible = true

func _on_inventory_button_pressed() -> void:
	toggle_inventory()

func _on_detective_button_pressed() -> void:
	toggle_detective_window()

func _on_align_minigames(pos: Vector2) -> void:
	hardik_fishing.global_position = pos.clamp(Vector2(0, 455.0), Vector2(2000, 2000))

# Start the background warning effect
func _start_warning() -> void:
	warning_active = true
	warning_flash_state = true

	background.texture = WARNING_BACKGROUND_1
	background.modulate = Color.WHITE

	warning_flash_timer.start()


# Alternate between warning backgrounds and adjust brightness
func _on_warning_flash_timeout() -> void:
	warning_flash_state = not warning_flash_state

	if warning_flash_state:
		background.texture = WARNING_BACKGROUND_1
		background.modulate = Color(1.0, 1.0, 1.0, 1.0)
	else:
		background.texture = WARNING_BACKGROUND_2
		background.modulate = Color(0.65, 0.65, 0.65, 1.0)


# Stop warning and restore original background
func _stop_warning() -> void:
	warning_active = false
	warning_flash_state = false

	warning_flash_timer.stop()

	background.texture = NORMAL_BACKGROUND
	background.modulate = Color.WHITE

	rapid_cast_count = 0
	last_cast_time_msec = -1

func _set_moon(t: float) -> void:
	moon.position.y = lerpf(moon_start_y, moon_end_y, t)
