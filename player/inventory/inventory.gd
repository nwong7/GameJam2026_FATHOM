class_name Inventory
extends Control

@onready var item_list: ItemList = $InventoryRect/ItemList
@onready var icon: TextureRect = $InventoryRect/VBoxContainer/Icon
@onready var title: Label = $InventoryRect/VBoxContainer/Title
@onready var description: RichTextLabel = $InventoryRect/VBoxContainer/Description
@onready var size_label: Label = $InventoryRect/VBoxContainer/PanelContainer/Size
@onready var rarity: Label = $InventoryRect/VBoxContainer/PanelContainer/Rarity
@onready var flavors: Label = $InventoryRect/VBoxContainer/Flavors
@onready var preferences: Label = $InventoryRect/VBoxContainer/PreferencesRow/Preferences

@onready var player: Player = %Player
@onready var item_selector: Control = $"../Item Selector/NinePatchRect/Icon"
@onready var world: Main = $"../.."

var item_array: Array = []
var equipped_index: int = -1
var num_evidence_collected: int = 0

signal new_item_added(new_item: Item)
signal item_removed(index_to_remove: int)

func _ready() -> void:
	reset()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("eat") and visible:
		eat()

func eat() -> void:
	var items_to_eat = item_list.get_selected_items()
	if items_to_eat.size() >= 1:
		var index_to_eat = items_to_eat[0]
		
		#only items of type Fish can be eaten
		if item_array[index_to_eat].type == Item.ItemType.Fish:
			player.emit_signal("mood_change", -item_array[index_to_eat].happiness)
			_on_item_removed(index_to_eat)
			reset()
			_play($"Audio/Chomp")


func _on_new_item_added(new_item: Item) -> void:
	#add the new item to the array
	item_array.push_back(new_item)
	
	#add the new item to the UI
	var new_index = item_list.add_item(new_item.name, new_item.icon)
	
	#disable the tooltip on the new item
	item_list.set_item_tooltip_enabled(new_index, false)
	
	if new_item.type == Item.ItemType.Evidence:
		num_evidence_collected += 1
		if num_evidence_collected == 5:
			world.evidence_ending = true


func _on_item_removed(index_to_remove: int) -> void:
		item_array.remove_at(index_to_remove)
		item_list.remove_item(index_to_remove)
			
		if index_to_remove < equipped_index:
			equipped_index -= 1
		elif index_to_remove == equipped_index:
			item_selector.texture = null
			equipped_index = -1
	

func _on_item_list_item_selected(index: int) -> void:
	var selected_item:Item = item_array[index]
	icon.texture = selected_item.icon
	title.text = selected_item.name
	description.text = selected_item.description
	
	var feet = selected_item.size / 12
	var inches = selected_item.size % 12
	size_label.text = ""
	if feet > 0:
		size_label.text += "{0}\'".format([feet])
	if inches > 0:
		size_label.text += " {0}\"".format([inches])
	
	match selected_item.rarity:
		Item.ItemRarity.Common:
			rarity.text = "*··"
		Item.ItemRarity.Rare:
			rarity.text = "**·"
		Item.ItemRarity.Epic:
			rarity.text = "***"
	
	flavors.text = "Flavors:  "
	for flavor in selected_item.tastes:
		flavors.text += Item.FlavorTags.keys()[flavor] + " "
	
	preferences.text = "Prefers:  "
	for flavor in selected_item.preferences:
		preferences.text += Item.FlavorTags.keys()[flavor] + " "


func _on_item_list_item_activated(index: int) -> void:
	equipped_index = index
	item_selector.texture = item_array[equipped_index].icon
	_play($"Audio/Equip")
	visible = false

func reset() -> void:
	icon.texture = null
	title.text = ""
	description.text = ""
	size_label.text = ""
	rarity.text = ""
	flavors.text = ""
	preferences.text = ""
	item_list.deselect_all()

func _play(player:AudioStreamPlayer) -> void:
	if !player.playing:
		player.play()


func _on_sell_button_pressed() -> void:
	var selected := item_list.get_selected_items()
	if selected.is_empty():
		return
	
	var index: int = selected[0]
	var item: Item = item_array[index]
	
	if item.type == Item.ItemType.Evidence:
		return
		
	player.add_coins(item.get_sell_price())
	_on_item_removed(index)
	reset()
