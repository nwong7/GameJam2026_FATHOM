class_name FishingQTEMovingBar
extends ColorRect

# Bar Speed: determines speed of moving bar, replace 200 with actual fish/item attribute when ready
@export var bar_speed:float = 200

# Initialize direction for moving bar
var direction:int = 1

# Set boundaries for moving bar
var qte_bar_min_y:float = 0
var qte_bar_max_y:float = 400 - size.y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Bar starts on top and moves down
	position.y += bar_speed * direction * delta
	
	# If bar hits edge, move the other direction
	if position.y < qte_bar_min_y:
		position.y = qte_bar_min_y
		direction = 1
	elif position.y > qte_bar_max_y:
		position.y = qte_bar_max_y
		direction = -1
