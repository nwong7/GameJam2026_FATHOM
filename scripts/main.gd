class_name Main
extends Node2D

@onready var inventory: Inventory = %Inventory

const Item = preload("res://scripts/item.gd")

var temp_icon:Texture2D = preload("res://assets/sprites/fish/ugly_fish_Chadlizabeth.png")
var A := Item.new("Fredrick Fish", "A simple fish with a single eye", temp_icon, Item.ItemType.Fish, Item.ItemRarity.Familiar, 10, 2, 10)

func _process(delta:float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		inventory.emit_signal("new_item_added", A)
	
	#right-click or press E to open/close inventory
	if Input.is_action_just_pressed("open_inventory"):
		if inventory.visible:
			inventory.visible = false
		else:
			inventory.visible = true
