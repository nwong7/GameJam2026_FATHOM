class_name Sparkle
extends Node2D
## Handles the logic for when a sparkle is clicked

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hardik_fishing: FishingQTEMovingBar = $"../CanvasLayer/HardikFishing/QTE/MovingBar"
@onready var rod: Rod = $"../Rod" # ref to the casting Rod
@onready var lifetime: Timer = $Lifetime
@onready var world: Main = $".."  # ref to the main world scene

var item: Item  #should be set to some Item from ItemDatabase
var mouse_tollerance: float = 15

func _ready() -> void:
	lifetime.wait_time = randf_range(2, 8)
	lifetime.paused = not FishingManager.is_idle()
	FishingManager.state_changed.connect(_on_fishing_state_changed)
	
	if item.type == Item.ItemType.Evidence:
		lifetime.wait_time = 20
	
	modulate = ItemDatabase.get_color(item)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("cast"):
		
		# Ignore sparkle clicks while a minigame is running
		if not FishingManager.is_idle():
			return
		
		# if the cursor is over the sparkle
		# align the minigames to here and
		# start the quick-time minigame
		var cursor = get_global_mouse_position()
		if global_position.distance_to(cursor) <= mouse_tollerance:
			world.emit_signal("align_minigames", global_position)
			hardik_fishing.emit_signal("begin", item)
			rod.can_cast = false
			queue_free()


func _on_lifetime_timeout() -> void:
	queue_free()
	
func _on_fishing_state_changed(new_state: int) -> void:
	lifetime.paused = new_state != FishingManager.State.IDLE
