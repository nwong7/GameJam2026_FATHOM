class_name ReelingGameMain
extends Node2D

@onready var inventory: Inventory = %Inventory
@onready var icon: NinePatchRect = $fish/NinePatchRect
@onready var rod: Rod = $"../../Rod"
@onready var player: Player = %Player
@onready var detective_window: DetectiveWindow = %DetectiveWindow
@onready var inside: Sprite2D = $outside/RigidBody2D/inside
@onready var rigid_body: RigidBody2D = $outside/RigidBody2D


var is_active:float = false
var is_on_bar = false
var difficulty:float = 10
var item_trying_to_reel:Item

@warning_ignore("unused_signal")
signal begin(item:Item)

func _ready() -> void:
	visible = false

func _on_area_2d_body_entered(_body: Node2D) -> void:
	is_on_bar = true
	
func _on_area_2d_body_exited(_body: Node2D) -> void:
	is_on_bar = false

func _on_timer_timeout() -> void:
	if !is_active:
		return
		
	if is_on_bar:
		%TextureProgressBar.value += 2 + rod.reel_bonus
		_play($Audio/ReelingIn)
		inside.modulate = Color(1, 1, 1, 1)
	else:
		%TextureProgressBar.value -= 3
		$Audio/ReelingIn.stop()
		inside.modulate = Color(1, 1, 1, 0.3)
	if %TextureProgressBar.value >= difficulty:
		is_active = false
		visible = false
		$Audio/ReelingIn.stop()
		_play($Audio/DunDunDaDa)
		if inventory.equipped_index >= 0:
			inventory.emit_signal("item_removed", inventory.equipped_index)
		
		if item_trying_to_reel.type == Item.ItemType.Evidence:
			player.emit_signal("mood_change", item_trying_to_reel.happiness)
			detective_window.puzzle.add_evidence(EvidenceDatabase.current_puzzle_database[EvidenceDatabase.num_evidence_collected])
			
			EvidenceDatabase.num_evidence_collected += 1

		else:
			inventory.emit_signal("new_item_added", item_trying_to_reel)
		
		rod.can_cast = true
		rod.line_2d.hide()
		FishingManager.set_state(FishingManager.State.IDLE)
		return
		
	if %TextureProgressBar.value <= 0:
		is_active = false
		visible = false
		_play($Audio/BooHoo)
		rod.can_cast = true
		rod.line_2d.hide()
		FishingManager.set_state(FishingManager.State.IDLE)

func _on_begin(item: Item) -> void:
	
	FishingManager.set_state(FishingManager.State.REELING)
	visible = true
	is_active = true
	item_trying_to_reel = item
	
	var bait = null
	if inventory.item_array.size() > 0 and inventory.equipped_index != -1:
		bait = inventory.item_array[inventory.equipped_index]
	
	difficulty = CatchDiffCalc.get_catch_difficulty(item, bait)
	%TextureProgressBar.value = difficulty / 2
	%TextureProgressBar.max_value = difficulty
	icon.texture = item.icon
	
	
func _play(audio_player:AudioStreamPlayer) -> void:
	if !audio_player.playing:
		audio_player.play()
