class_name FishingQTEMovingBar
extends ColorRect

@export var bar_speed:float = 200
var direction:int = 1
var qte_bar_min_y:float = 0
var qte_bar_max_y:float = 400 - 8.225

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	
	position.y += bar_speed * direction * delta
	
	if position.y < qte_bar_min_y:
		position.y = qte_bar_min_y
		direction = 1
	elif position.y > qte_bar_max_y:
		position.y = qte_bar_max_y
		direction = -1
