class_name Main
extends Node2D

@onready var inventory: Inventory = %Inventory
@onready var detective_window: DetectiveWindow = %DetectiveWindow
@onready var player: Player = %Player
@onready var sparkle_spawn_timer: Timer = $SparkleSpawnTimer
@onready var evidence_spawn_timer: Timer = $EvidenceSpawnTimer
@onready var cast_label: Label = $CanvasLayer/CastingCounter/Label
@onready var rod: Rod = $Rod

var sparkle_scene:PackedScene = preload("uid://ba6ubpiblmm01")
var casting_bound_top:float = 320
var casting_bound_bottom:float = 630
var casting_bound_left:float = 70
var casting_bound_right:float = 1120

# Keep track of casts
var cast_count: int = 0
const CAST_LIMIT: int = 30

var _epic_rarity_chance: float = 10
var _rare_rarity_chance: float = 30

var ending_triggered: bool = false
var evidence_ending = false

func _ready() -> void:
	inventory.visible = false
	player.mood_change.connect(_on_player_mood_change)


func _process(delta:float) -> void:
	
	#press E to open/close inventory
	if Input.is_action_just_pressed("open_inventory"):
		if player.is_fishing:
			return
			
		if inventory.visible:
			inventory.visible = false
			rod.can_cast = true
		else:
			inventory.visible = true
			rod.can_cast = false
			inventory.reset()
			
	if Input.is_action_just_pressed("open_detective_window"):
		if player.is_fishing:
			return
			
		if detective_window.visible:
			detective_window.visible = false
			rod.can_cast = true
		else:
			rod.can_cast = false
			detective_window.visible = true
			
	


func generate() -> void:
	
	#create new ripple object
	var sparkle_spawn_point: Vector2 = Vector2(randf_range(casting_bound_left, casting_bound_right), randf_range(casting_bound_top, casting_bound_bottom))
	var sparkle := sparkle_scene.instantiate() as Node2D
	
	#determine if we can use creepy and normal or only normal items
	var use_creepy = false
	if player.mood >= 40:
		if randi_range(0, 2) > 0:
			use_creepy = true
			
		
	#determine what rarity this item should be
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

	var new_item := database_selected.pick_random().duplicate() as Item
	new_item.size = clampi(new_item.size + randi_range(-new_item.size * 2, new_item.size * 2), 1, 200)
	sparkle.item = new_item
	
	get_tree().current_scene.add_child(sparkle)
	sparkle.global_position = sparkle_spawn_point
	print(sparkle.item.name)

func generate_evidence() -> void:
	#create new ripple object
	var sparkle_spawn_point: Vector2 = Vector2(randf_range(casting_bound_left, casting_bound_right), randf_range(casting_bound_top, casting_bound_bottom))
	var sparkle := sparkle_scene.instantiate() as Node2D
	var new_item := ItemDatabase.evidence_item_database[detective_window.num_evidence_collected].duplicate() as Item
	sparkle.item = new_item
	
	get_tree().current_scene.add_child(sparkle)
	sparkle.global_position = sparkle_spawn_point
	
	

func _on_sparkle_spawn_timer_timeout() -> void:
	generate()
	sparkle_spawn_timer.wait_time = randf_range(1, 4)
	
func count_cast() -> void:
	cast_count += 1
	print("Fishing casts: ", cast_count)
	cast_label.text = "Casts\n{0}/{1}".format([CAST_LIMIT - cast_count, CAST_LIMIT])
	
	if (cast_count == CAST_LIMIT and player.mood < 100):
		_trigger_ending("res://endings/ending_bad.tscn")

func _on_player_mood_change(_value: float) -> void:
	if player.mood >= 100:
		_trigger_ending("res://endings/ending_insane.tscn")


func _trigger_ending(scene_path: String) -> void:
	print(scene_path)
	if ending_triggered:
		return
	ending_triggered = true
	sparkle_spawn_timer.stop()
	evidence_spawn_timer.stop()
	get_tree().change_scene_to_file(scene_path)


func _on_evidence_spawn_timer_timeout() -> void:
	if evidence_ending == true:
		_trigger_ending("res://endings/ending_happy.tscn")
	else:
		generate_evidence()
