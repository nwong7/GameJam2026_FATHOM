class_name Inventory
extends Control

@onready var item_list: ItemList = $InventoryRect/ItemList
@onready var icon: TextureRect = $InventoryRect/VBoxContainer/Icon
@onready var title: Label = $InventoryRect/VBoxContainer/Title
@onready var description: RichTextLabel = $InventoryRect/VBoxContainer/Description

const Item = preload("res://scripts/item.gd")

var item_array: Array = []

signal new_item_added(new_item: Item)

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_new_item_added(new_item: Item) -> void:
	#add the new item to the array
	item_array.push_front(new_item)
	
	#add the new item to the UI
	var new_index = item_list.add_item(new_item.name, new_item.icon)
	
	#disable the tooltip on the new item
	item_list.set_item_tooltip_enabled(new_index, false)


func _on_item_list_item_selected(index: int) -> void:
	var selected_item:Item = item_array[index]
	icon.texture = selected_item.icon
	title.text = selected_item.name
	description.text = selected_item.description
