class_name Main
extends Node2D

@onready var inventory: Inventory = %Inventory
@onready var music: AudioStreamPlayer = $Music
@onready var player: Player = %Player


var temp_icon:Texture2D = preload("res://assets/sprites/fish/ugly_fish_Chadlizabeth.png")
var A := Item.new("Fredrick Fish", "A simple fish with a single eye", temp_icon, Item.ItemType.Fish, Item.ItemRarity.Common, 120, randi_range(1, 30), 10, [Item.FlavorTags.Salty], [Item.FlavorTags.Flaky])

func _ready() -> void:
	inventory.visible = false
	music.play()


func _process(delta:float) -> void:
	#for testing
	#adds a fish to inventory
	if Input.is_action_just_pressed("ui_accept"):
		inventory.emit_signal("new_item_added", A)
	
	#right-click or press E to open/close inventory
	if Input.is_action_just_pressed("open_inventory"):
		if player.is_fishing:
			return
			
		if inventory.visible:
			inventory.visible = false
		else:
			inventory.visible = true
			
