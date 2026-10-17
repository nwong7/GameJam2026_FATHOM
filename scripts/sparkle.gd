class_name Sparkle
extends Node2D

@onready var hardik_fishing: FishingQTEMovingBar = $"../CanvasLayer/HardikFishing/QTE/MovingBar"

var temp_icon:Texture2D = preload("res://assets/sprites/fish/ugly_fish_Chadlizabeth.png")
var A := Item.new("Bobbert", "exquisite", temp_icon, Item.ItemType.Fish, Item.ItemRarity.Common, 200, 15, 10, [Item.FlavorTags.Salty, Item.FlavorTags.Flaky], [Item.FlavorTags.Flaky])

var item:Item = A  #should be set to some fish value by code, not A
var mouse_tollerance:float = 15

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast"):
		var cursor = get_global_mouse_position()
		if global_position.distance_to(cursor) <= mouse_tollerance:
			hardik_fishing.emit_signal("begin", item)
