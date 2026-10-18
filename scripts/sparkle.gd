class_name Sparkle
extends Node2D

@onready var hardik_fishing: FishingQTEMovingBar = $"../CanvasLayer/HardikFishing/QTE/MovingBar"
@onready var rod: Rod = $"../Rod"


var item:Item = ItemDatabase.item_database[2]  #should be set to some fish value by code
var mouse_tollerance:float = 15


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("cast"):
		var cursor = get_global_mouse_position()
		if global_position.distance_to(cursor) <= mouse_tollerance:
			hardik_fishing.emit_signal("begin", item)
			rod.can_cast = false
