class_name FishingQTETarget
extends ColorRect

var qte_target_min_y:float = 0
var qte_target_max_y:float = 400 - size.y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.y = randf_range(qte_target_min_y, qte_target_max_y)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
