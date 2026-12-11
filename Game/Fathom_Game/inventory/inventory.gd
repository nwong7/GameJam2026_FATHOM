class_name Inventory
extends Control
## Handles maintaining Items in the player's inventory
## and the player eating Items to regain mood
## and the player selecting Items as bait

@warning_ignore("unused_signal")
signal new_item_added(new_item: Item)
@warning_ignore("unused_signal")
signal item_removed(index_to_remove: int)

# vars for storing Items
var item_array: Array = []
var equipped_index: int = -1
var num_evidence_collected: int = 0

# vars for ui tweening
var ui_initial_pos: Vector2
var ui_slide_offset: Vector2 = Vector2(1152, 0)
var ui_slide_time: float = 0.5

## refs to inventory ui components
@onready var item_list: ItemList = $InventoryRect/ItemList
@onready var icon: TextureRect = $InventoryRect/PanelContainer/VBoxContainer/Icon
@onready var title: Label = $InventoryRect/PanelContainer/VBoxContainer/Title
@onready var description: RichTextLabel = $InventoryRect/PanelContainer/VBoxContainer/Description
@onready var panel: PanelContainer = $InventoryRect/PanelContainer/VBoxContainer/PanelContainer
@onready var size_label: Label = $InventoryRect/PanelContainer/VBoxContainer/PanelContainer/Size
@onready var rarity: RichTextLabel = $InventoryRect/PanelContainer/VBoxContainer/PanelContainer/Rarity
@onready var flavors: Label = $InventoryRect/PanelContainer/VBoxContainer/Flavors
@onready var preferences: Label = $InventoryRect/PanelContainer/VBoxContainer/Preferences
@onready var value_label: Label = $InventoryRect/PanelContainer/VBoxContainer/Value
@onready var item_selector: Control = $"../Item Selector/NinePatchRect/Icon"

# refs outside of ui
@onready var player: Player = %Player
@onready var world: Main = $"../.."

func _ready() -> void:
	ui_initial_pos = global_position
	_setup_selection_box()
	reset()

func _setup_selection_box() -> void:
	var box: StyleBox = panel.get_theme_stylebox("panel").duplicate()
	item_list.add_theme_stylebox_override("selected", box)
	item_list.add_theme_stylebox_override("selected_focus", box)
	item_list.add_theme_stylebox_override("hovered_selected", box)
	item_list.add_theme_stylebox_override("hovered_selected_focus", box)

func _process(_delta: float) -> void:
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


func _on_item_removed(index_to_remove: int) -> void:
		item_array.remove_at(index_to_remove)
		item_list.remove_item(index_to_remove)
			
		# if removing the current bait, remove it from the bait ui
		# if removing before bait, shift equipped index so right item is bait
		if index_to_remove < equipped_index:
			equipped_index -= 1
		elif index_to_remove == equipped_index:
			item_selector.texture = null
			equipped_index = -1

## display the info for the currently selected Item
func _on_item_list_item_selected(index: int) -> void:
	_play($"Audio/Select")
	var selected_item:Item = item_array[index]
	icon.texture = selected_item.icon
	title.visible = true
	title.text = selected_item.name
	description.text = selected_item.description
	panel.visible = true
	
	var feet = floori(float(selected_item.size) / 12)
	var inches = selected_item.size % 12
	size_label.text = ""
	if feet > 0:
		size_label.text += "{0}\'".format([feet])
	if inches > 0:
		size_label.text += " {0}\"".format([inches])
	
	match selected_item.rarity:
		Item.ItemRarity.Common:
			rarity.text = "[color=WHITE]Common"
		Item.ItemRarity.Rare:
			rarity.text = "[color=GOLD]Rare"
		Item.ItemRarity.Epic:
			rarity.text = "[color=REBECCA_PURPLE]Epic"
	
	flavors.text = "Flavors:  "
	for flavor in selected_item.tastes:
		flavors.text += Item.FlavorTags.keys()[flavor] + " "
	
	preferences.text = "Prefers:  "
	for flavor in selected_item.preferences:
		preferences.text += Item.FlavorTags.keys()[flavor] + " "
	
	value_label.text = "Value:  {0}c".format([selected_item.get_sell_price()])


func _on_item_list_item_activated(index: int) -> void:
	equipped_index = index
	item_selector.texture = item_array[equipped_index].icon
	_play($"Audio/Equip")
	ui_drop_out()

## reset the description half of the inventory to be blank
func reset() -> void:
	icon.texture = null
	title.visible = false
	title.text = ""
	description.text = ""
	panel.visible = false
	size_label.text = ""
	rarity.text = ""
	flavors.text = ""
	preferences.text = ""
	value_label.text = ""
	item_list.deselect_all()

## ui button pressed functions

func _on_cancel_button_pressed() -> void:
	ui_drop_out()

func _on_arrow_button_pressed() -> void:
	world.detective_window.slide_in()
	slide_out()

## ui animation functions

func slide_in() -> void:
	global_position = global_position + ui_slide_offset
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position - ui_slide_offset, ui_slide_time).set_ease(Tween.EASE_OUT)
	visible = true
	
func slide_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position + ui_slide_offset, ui_slide_time).set_ease(Tween.EASE_OUT)
	tween.finished.connect(ui_reset)
	
func ui_drop_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", global_position + Vector2(0, 20), 0.1).set_ease(Tween.EASE_OUT)
	tween.finished.connect(ui_reset)
	
func ui_reset() -> void:
	visible = false
	global_position = ui_initial_pos


func sell_item(index: int) -> bool:
	if index < 0 or index >= item_array.size():
		return false

	var item: Item = item_array[index]
	if item.type == Item.ItemType.Evidence:
		return false

	player.add_coins(item.get_sell_price())
	_on_item_removed(index)
	return true


func _play(audio_player:AudioStreamPlayer) -> void:
	if !audio_player.playing:
		audio_player.play()
