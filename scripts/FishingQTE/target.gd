class_name FishingQTETarget
extends ColorRect

# Set spawn boundaries for target
var qte_target_min_y:float = 0
var qte_target_max_y:float = 400 - size.y

# Catch Size: determines target size, moving bar y size is 8.225, make sure minimum catch size is at least around 10
# Once fish/item lists have been made, replace randf_range with that attribute
var fish_item_catch_size:float = randf_range(10, 30)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.y = randf_range(qte_target_min_y, qte_target_max_y)
	size.y = fish_item_catch_size
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
